package qrfix;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/**
 * Pure-Java RFC 4226 (HOTP) / RFC 6238 (TOTP) implementation.
 * No Android dependencies so it can be unit-tested on a plain JVM.
 */
public final class TotpHelper {

    private TotpHelper() {}

    private static final String BASE32_ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";

    /** Decode RFC 4648 Base32 (case-insensitive, ignores spaces, '-' and '=' padding). */
    public static byte[] base32Decode(String input) {
        if (input == null) throw new IllegalArgumentException("empty secret");
        StringBuilder clean = new StringBuilder();
        for (int i = 0; i < input.length(); i++) {
            char c = Character.toUpperCase(input.charAt(i));
            if (c == ' ' || c == '-' || c == '=' || c == '\t' || c == '\r' || c == '\n') continue;
            clean.append(c);
        }
        String s = clean.toString();
        if (s.isEmpty()) throw new IllegalArgumentException("empty secret");
        int outLen = (s.length() * 5) / 8;
        byte[] out = new byte[outLen];
        int buffer = 0;
        int bitsLeft = 0;
        int idx = 0;
        for (int i = 0; i < s.length(); i++) {
            int val = BASE32_ALPHABET.indexOf(s.charAt(i));
            if (val < 0) throw new IllegalArgumentException("invalid base32 char: " + s.charAt(i));
            buffer = (buffer << 5) | val;
            bitsLeft += 5;
            if (bitsLeft >= 8) {
                bitsLeft -= 8;
                if (idx < outLen) {
                    out[idx++] = (byte) ((buffer >> bitsLeft) & 0xFF);
                }
            }
        }
        return out;
    }

    /** Map flexible algorithm names (SHA1 / SHA-256 / HmacSHA512 ...) to JCE Mac names. */
    public static String hmacAlgorithmName(String algorithm) {
        if (algorithm == null) return "HmacSHA1";
        String a = algorithm.toUpperCase().replace("-", "").replace("_", "").replace(" ", "");
        if (a.contains("SHA512")) return "HmacSHA512";
        if (a.contains("SHA256")) return "HmacSHA256";
        if (a.contains("SHA1") || a.isEmpty()) return "HmacSHA1";
        return "HmacSHA1";
    }

    public static int parseDigits(String digits, int fallback) {
        try {
            int d = Integer.parseInt(digits == null ? "" : digits.trim());
            if (d < 4) return fallback;
            if (d > 10) return 10;
            return d;
        } catch (Throwable ignored) {
            return fallback;
        }
    }

    public static long parsePeriod(String period, long fallback) {
        try {
            long p = Long.parseLong(period == null ? "" : period.trim());
            if (p <= 0) return fallback;
            if (p > 86400L) return 86400L;
            return p;
        } catch (Throwable ignored) {
            return fallback;
        }
    }

    /**
     * Compute a TOTP code for an explicit Unix time (seconds).
     * Returns "" on any invalid secret/parameter instead of throwing.
     */
    public static String computeTotp(String secretBase32, String algorithm, int digits, long periodSeconds, long timeSeconds) {
        try {
            if (digits <= 0) digits = 6;
            if (digits > 10) digits = 10;
            if (periodSeconds <= 0) periodSeconds = 30L;
            byte[] key = base32Decode(secretBase32);
            if (key.length == 0) return "";
            String macName = hmacAlgorithmName(algorithm);
            Mac mac = Mac.getInstance(macName);
            mac.init(new SecretKeySpec(key, macName));
            long counter = timeSeconds / periodSeconds;
            byte[] msg = new byte[8];
            for (int i = 7; i >= 0; i--) {
                msg[i] = (byte) (counter & 0xFF);
                counter >>= 8;
            }
            byte[] hash = mac.doFinal(msg);
            int offset = hash[hash.length - 1] & 0x0F;
            long binary = ((long) (hash[offset] & 0x7F) << 24)
                    | ((long) (hash[offset + 1] & 0xFF) << 16)
                    | ((long) (hash[offset + 2] & 0xFF) << 8)
                    | ((long) (hash[offset + 3] & 0xFF));
            long modulus = 1L;
            for (int i = 0; i < digits; i++) modulus *= 10L;
            long code = binary % modulus;
            String raw = Long.toString(code);
            StringBuilder sb = new StringBuilder();
            for (int i = raw.length(); i < digits; i++) sb.append('0');
            sb.append(raw);
            return sb.toString();
        } catch (Throwable ignored) {
            return "";
        }
    }

    /** Convenience: compute TOTP for the current wall-clock time. */
    public static String currentCode(String secretBase32, String algorithm, int digits, long periodSeconds) {
        return computeTotp(secretBase32, algorithm, digits, periodSeconds, System.currentTimeMillis() / 1000L);
    }

    /** Seconds remaining in the current TOTP step (30..1 for a 30s period). */
    public static int remainingSeconds(long periodSeconds) {
        if (periodSeconds <= 0) periodSeconds = 30L;
        long now = System.currentTimeMillis() / 1000L;
        long rem = periodSeconds - (now % periodSeconds);
        if (rem <= 0) rem = periodSeconds;
        if (rem > Integer.MAX_VALUE) rem = Integer.MAX_VALUE;
        return (int) rem;
    }

    /** Format code for display, e.g. "482 910" (6) or "1234 5678" (8). */
    public static String formatCode(String code) {
        if (code == null || code.length() < 6) return code == null ? "" : code;
        int mid = (code.length() + 1) / 2;
        return code.substring(0, mid) + " " + code.substring(mid);
    }
}
