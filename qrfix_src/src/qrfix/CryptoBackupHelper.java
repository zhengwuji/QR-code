package qrfix;

import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.SecureRandom;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.crypto.Cipher;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.PBEKeySpec;
import javax.crypto.spec.SecretKeySpec;

/**
 * Password-based AES-256-GCM backup envelope (pure JDK, no Android dependencies).
 *
 * Envelope JSON:
 * {"qrfix_encrypted":true,"v":1,"iter":100000,"salt":"base64","iv":"base64","ct":"base64"}
 *
 * Key derivation: PBKDF2WithHmacSHA256 (100,000 iterations, random 16-byte salt)
 * with a fallback to PBKDF2WithHmacSHA1 only when the runtime lacks SHA256 PBKDF2.
 * Cipher: AES/GCM/NoPadding with a random 12-byte IV and 128-bit auth tag.
 */
public final class CryptoBackupHelper {

    public static final int ITERATIONS = 100000;
    public static final int SALT_BYTES = 16;
    public static final int IV_BYTES = 12;
    public static final int TAG_BITS = 128;
    public static final int VERSION = 1;

    private static final Pattern FIELD_ENCRYPTED = Pattern.compile("\"qrfix_encrypted\"\\s*:\\s*(true|false)");
    private static final Pattern FIELD_SALT = Pattern.compile("\"salt\"\\s*:\\s*\"([^\"]+)\"");
    private static final Pattern FIELD_IV = Pattern.compile("\"iv\"\\s*:\\s*\"([^\"]+)\"");
    private static final Pattern FIELD_CT = Pattern.compile("\"ct\"\\s*:\\s*\"([^\"]+)\"");
    private static final Pattern FIELD_ITER = Pattern.compile("\"iter\"\\s*:\\s*(\\d+)");
    private static final Pattern FIELD_V = Pattern.compile("\"v\"\\s*:\\s*(\\d+)");

    private CryptoBackupHelper() {}

    public static boolean isEncrypted(String text) {
        if (text == null) return false;
        Matcher m = FIELD_ENCRYPTED.matcher(text);
        return m.find() && "true".equalsIgnoreCase(m.group(1));
    }

    public static String encrypt(String plaintext, String password) throws Exception {
        if (plaintext == null) throw new IllegalArgumentException("plaintext is null");
        if (password == null || password.isEmpty()) throw new GeneralSecurityException("password is empty");
        SecureRandom rnd = new SecureRandom();
        byte[] salt = new byte[SALT_BYTES];
        byte[] iv = new byte[IV_BYTES];
        rnd.nextBytes(salt);
        rnd.nextBytes(iv);

        SecretKey key = deriveKey(password, salt, ITERATIONS);
        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        cipher.init(Cipher.ENCRYPT_MODE, key, new GCMParameterSpec(TAG_BITS, iv));
        byte[] ct = cipher.doFinal(plaintext.getBytes(StandardCharsets.UTF_8));

        StringBuilder sb = new StringBuilder();
        sb.append("{\"qrfix_encrypted\":true")
          .append(",\"v\":").append(VERSION)
          .append(",\"iter\":").append(ITERATIONS)
          .append(",\"salt\":\"").append(b64Encode(salt)).append("\"")
          .append(",\"iv\":\"").append(b64Encode(iv)).append("\"")
          .append(",\"ct\":\"").append(b64Encode(ct)).append("\"}");
        return sb.toString();
    }

    public static String decrypt(String envelopeJson, String password) throws Exception {
        if (envelopeJson == null) throw new GeneralSecurityException("empty backup");
        if (password == null || password.isEmpty()) throw new GeneralSecurityException("password is empty");
        if (!isEncrypted(envelopeJson)) throw new GeneralSecurityException("not an encrypted backup");
        Matcher mSalt = FIELD_SALT.matcher(envelopeJson);
        Matcher mIv = FIELD_IV.matcher(envelopeJson);
        Matcher mCt = FIELD_CT.matcher(envelopeJson);
        if (!mSalt.find() || !mIv.find() || !mCt.find()) {
            throw new GeneralSecurityException("malformed encrypted backup");
        }
        Matcher mIter = FIELD_ITER.matcher(envelopeJson);
        int iter = ITERATIONS;
        if (mIter.find()) {
            try {
                iter = Integer.parseInt(mIter.group(1));
            } catch (Throwable ignored) {
                iter = ITERATIONS;
            }
        }
        if (iter < 1000) iter = 1000;
        if (iter > 2000000) iter = 2000000;
        Matcher mV = FIELD_V.matcher(envelopeJson);
        if (mV.find()) {
            try {
                int v = Integer.parseInt(mV.group(1));
                if (v != VERSION) throw new GeneralSecurityException("unsupported backup version: " + v);
            } catch (NumberFormatException ignored) {}
        }

        byte[] salt = b64Decode(mSalt.group(1));
        byte[] iv = b64Decode(mIv.group(1));
        byte[] ct = b64Decode(mCt.group(1));
        if (salt == null || iv == null || ct == null || iv.length == 0 || ct.length < 16) {
            throw new GeneralSecurityException("malformed encrypted backup data");
        }
        SecretKey key = deriveKey(password, salt, iter);
        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        cipher.init(Cipher.DECRYPT_MODE, key, new GCMParameterSpec(TAG_BITS, iv));
        byte[] pt = cipher.doFinal(ct);
        return new String(pt, StandardCharsets.UTF_8);
    }

    /** Returns plaintext for plaintext backups, decrypts encrypted ones with the given password. */
    public static String decryptIfNeeded(String content, String password) throws Exception {
        if (content == null) throw new GeneralSecurityException("empty backup");
        if (!isEncrypted(content)) return content;
        return decrypt(content, password);
    }

    private static SecretKey deriveKey(String password, byte[] salt, int iterations) throws Exception {
        PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, iterations, 256);
        SecretKeyFactory factory;
        try {
            factory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");
        } catch (Throwable noSha256) {
            // Android API 24-25 (and some old JVMs) only ship PBKDF2WithHmacSHA1.
            factory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA1");
        }
        byte[] keyBytes = factory.generateSecret(spec).getEncoded();
        return new SecretKeySpec(keyBytes, "AES");
    }

    // ---- Self-contained Base64 (avoids java.util.Base64 which is API 26+ on Android) ----

    private static final char[] B64_ENC = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".toCharArray();

    public static String b64Encode(byte[] data) {
        if (data == null) return "";
        StringBuilder sb = new StringBuilder(((data.length + 2) / 3) * 4);
        int i = 0;
        while (i < data.length) {
            int b0 = data[i++] & 0xFF;
            int b1 = i < data.length ? (data[i++] & 0xFF) : -1;
            int b2 = i < data.length ? (data[i++] & 0xFF) : -1;
            sb.append(B64_ENC[(b0 >> 2) & 0x3F]);
            if (b1 >= 0) {
                sb.append(B64_ENC[((b0 << 4) | (b1 >> 4)) & 0x3F]);
                if (b2 >= 0) {
                    sb.append(B64_ENC[((b1 << 2) | (b2 >> 6)) & 0x3F]);
                    sb.append(B64_ENC[b2 & 0x3F]);
                } else {
                    sb.append(B64_ENC[(b1 << 2) & 0x3F]);
                    sb.append('=');
                }
            } else {
                sb.append(B64_ENC[(b0 << 4) & 0x3F]);
                sb.append("==");
            }
        }
        return sb.toString();
    }

    public static byte[] b64Decode(String s) {
        if (s == null) return null;
        int len = s.length();
        if ((len & 3) != 0) return null;
        int pad = 0;
        if (len > 0 && s.charAt(len - 1) == '=') pad++;
        if (len > 1 && s.charAt(len - 2) == '=') pad++;
        byte[] out = new byte[(len / 4) * 3 - pad];
        int op = 0;
        for (int i = 0; i < len; i += 4) {
            int c0 = b64Val(s.charAt(i));
            int c1 = b64Val(s.charAt(i + 1));
            int c2 = s.charAt(i + 2) == '=' ? -2 : b64Val(s.charAt(i + 2));
            int c3 = s.charAt(i + 3) == '=' ? -2 : b64Val(s.charAt(i + 3));
            if (c0 < 0 || c1 < 0 || (c2 < 0 && c2 != -2) || (c3 < 0 && c3 != -2)) return null;
            if (c2 == -2 && c3 != -2) return null;
            int triple = (c0 << 18) | (c1 << 12) | ((c2 < 0 ? 0 : c2) << 6) | (c3 < 0 ? 0 : c3);
            if (op < out.length) out[op++] = (byte) ((triple >> 16) & 0xFF);
            if (c2 != -2 && op < out.length) out[op++] = (byte) ((triple >> 8) & 0xFF);
            if (c3 != -2 && op < out.length) out[op++] = (byte) (triple & 0xFF);
        }
        return out;
    }

    private static int b64Val(char c) {
        if (c >= 'A' && c <= 'Z') return c - 'A';
        if (c >= 'a' && c <= 'z') return c - 'a' + 26;
        if (c >= '0' && c <= '9') return c - '0' + 52;
        if (c == '+') return 62;
        if (c == '/') return 63;
        return -1;
    }
}
