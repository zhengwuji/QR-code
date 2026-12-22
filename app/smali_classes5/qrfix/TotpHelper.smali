.class public final Lqrfix/TotpHelper;
.super Ljava/lang/Object;
.source "TotpHelper.java"


# static fields
.field private static final BASE32_ALPHABET:Ljava/lang/String; = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static base32Decode(Ljava/lang/String;)[B
    .locals 9

    const-string v0, "empty secret"

    if-eqz p0, :cond_8

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    const/16 v5, 0x20

    if-eq v4, v5, :cond_1

    const/16 v5, 0x2d

    if-eq v4, v5, :cond_1

    const/16 v5, 0x3d

    if-eq v4, v5, :cond_1

    const/16 v5, 0x9

    if-eq v4, v5, :cond_1

    const/16 v5, 0xd

    if-eq v4, v5, :cond_1

    const/16 v5, 0xa

    if-ne v4, v5, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x5

    const/16 v1, 0x8

    div-int/2addr v0, v1

    new-array v3, v0, [B

    move v4, v2

    move v5, v4

    move v6, v5

    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v2, v7, :cond_6

    const-string v7, "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-ltz v7, :cond_5

    shl-int/lit8 v4, v4, 0x5

    or-int/2addr v4, v7

    add-int/lit8 v7, v5, 0x5

    if-lt v7, v1, :cond_3

    add-int/lit8 v5, v5, -0x3

    if-ge v6, v0, :cond_4

    add-int/lit8 v7, v6, 0x1

    shr-int v8, v4, v5

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v3, v6

    move v6, v7

    goto :goto_3

    :cond_3
    move v5, v7

    :cond_4
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "invalid base32 char: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    return-object v3

    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static computeTotp(Ljava/lang/String;Ljava/lang/String;IJJ)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    if-gtz p2, :cond_0

    const/4 p2, 0x6

    :cond_0
    const/16 v1, 0xa

    if-le p2, v1, :cond_1

    move p2, v1

    :cond_1
    const-wide/16 v1, 0x0

    cmp-long v1, p3, v1

    if-gtz v1, :cond_2

    const-wide/16 p3, 0x1e

    :cond_2
    :try_start_0
    invoke-static {p0}, Lqrfix/TotpHelper;->base32Decode(Ljava/lang/String;)[B

    move-result-object p0

    array-length v1, p0

    if-nez v1, :cond_3

    return-object v0

    :cond_3
    invoke-static {p1}, Lqrfix/TotpHelper;->hmacAlgorithmName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v2, p0, p1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    div-long/2addr p5, p3

    const/16 p0, 0x8

    new-array p1, p0, [B

    const/4 p3, 0x7

    :goto_0
    if-ltz p3, :cond_4

    const-wide/16 v2, 0xff

    and-long/2addr v2, p5

    long-to-int p4, v2

    int-to-byte p4, p4

    aput-byte p4, p1, p3

    shr-long/2addr p5, p0

    add-int/lit8 p3, p3, -0x1

    goto :goto_0

    :cond_4
    invoke-virtual {v1, p1}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p1

    array-length p3, p1

    add-int/lit8 p3, p3, -0x1

    aget-byte p3, p1, p3

    and-int/lit8 p3, p3, 0xf

    aget-byte p4, p1, p3

    and-int/lit8 p4, p4, 0x7f

    int-to-long p4, p4

    const/16 p6, 0x18

    shl-long/2addr p4, p6

    add-int/lit8 p6, p3, 0x1

    aget-byte p6, p1, p6

    and-int/lit16 p6, p6, 0xff

    int-to-long v1, p6

    const/16 p6, 0x10

    shl-long/2addr v1, p6

    or-long/2addr p4, v1

    add-int/lit8 p6, p3, 0x2

    aget-byte p6, p1, p6

    and-int/lit16 p6, p6, 0xff

    int-to-long v1, p6

    shl-long/2addr v1, p0

    or-long/2addr p4, v1

    add-int/lit8 p3, p3, 0x3

    aget-byte p0, p1, p3

    and-int/lit16 p0, p0, 0xff

    int-to-long p0, p0

    or-long/2addr p0, p4

    const-wide/16 p3, 0x1

    const/4 p5, 0x0

    :goto_1
    if-ge p5, p2, :cond_5

    const-wide/16 v1, 0xa

    mul-long/2addr p3, v1

    add-int/lit8 p5, p5, 0x1

    goto :goto_1

    :cond_5
    rem-long/2addr p0, p3

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p3

    :goto_2
    if-ge p3, p2, :cond_6

    const/16 p4, 0x30

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    :cond_6
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method public static currentCode(Ljava/lang/String;Ljava/lang/String;IJ)Ljava/lang/String;
    .locals 11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long v9, v0, v2

    move-object v4, p0

    move-object v5, p1

    move v6, p2

    move-wide v7, p3

    invoke-static/range {v4 .. v10}, Lqrfix/TotpHelper;->computeTotp(Ljava/lang/String;Ljava/lang/String;IJJ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formatCode(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    div-int/lit8 v0, v0, 0x2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    if-nez p0, :cond_2

    const-string p0, ""

    :cond_2
    return-object p0
.end method

.method public static hmacAlgorithmName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "HmacSHA1"

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "_"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "SHA512"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p0, "HmacSHA512"

    return-object p0

    :cond_1
    const-string v1, "SHA256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p0, "HmacSHA256"

    return-object p0

    :cond_2
    const-string v1, "SHA1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    :cond_3
    return-object v0
.end method

.method public static parseDigits(Ljava/lang/String;I)I
    .locals 1

    if-nez p0, :cond_0

    :try_start_0
    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x4

    if-ge p0, v0, :cond_1

    goto :goto_1

    :cond_1
    const/16 p1, 0xa

    if-le p0, p1, :cond_2

    return p1

    :cond_2
    return p0

    :catchall_0
    :goto_1
    return p1
.end method

.method public static parsePeriod(Ljava/lang/String;J)J
    .locals 4

    if-nez p0, :cond_0

    :try_start_0
    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gtz p0, :cond_1

    goto :goto_1

    :cond_1
    const-wide/32 p0, 0x15180

    cmp-long p2, v0, p0

    if-lez p2, :cond_2

    return-wide p0

    :cond_2
    return-wide v0

    :catchall_0
    :goto_1
    return-wide p1
.end method

.method public static remainingSeconds(J)I
    .locals 6

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    const-wide/16 p0, 0x1e

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    rem-long/2addr v2, p0

    sub-long v2, p0, v2

    cmp-long v0, v2, v0

    if-gtz v0, :cond_1

    goto :goto_0

    :cond_1
    move-wide p0, v2

    :goto_0
    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p0, v0

    if-lez v2, :cond_2

    move-wide p0, v0

    :cond_2
    long-to-int p0, p0

    return p0
.end method
