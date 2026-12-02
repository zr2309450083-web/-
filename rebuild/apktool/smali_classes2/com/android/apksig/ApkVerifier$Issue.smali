.class public final enum Lcom/android/apksig/ApkVerifier$Issue;
.super Ljava/lang/Enum;
.source "ApkVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/ApkVerifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Issue"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/apksig/ApkVerifier$Issue;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum APK_SIG_BLOCK_UNKNOWN_ENTRY_ID:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_DUPLICATE_MANIFEST_SECTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_DUPLICATE_SIG_FILE_SECTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_DUPLICATE_ZIP_ENTRY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_MALFORMED_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_MANIFEST_MAIN_SECTION_DIGEST_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_MANIFEST_SECTION_DIGEST_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_MISSING_APK_SIG_REFERENCED:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_MISSING_FILE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_MISSING_VERSION_ATTR_IN_SIG_FILE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_MISSING_ZIP_ENTRY_REFERENCED_IN_MANIFEST:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_NO_APK_SIG_STRIP_PROTECTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_NO_MANIFEST:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_NO_MANIFEST_DIGEST_IN_SIG_FILE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_NO_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_NO_SIGNED_ZIP_ENTRIES:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_NO_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_NO_ZIP_ENTRY_DIGEST_IN_MANIFEST:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_NO_ZIP_ENTRY_DIGEST_IN_SIG_FILE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_PARSE_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_UNKNOWN_APK_SIG_SCHEME_ID:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_UNNNAMED_MANIFEST_SECTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_UNNNAMED_SIG_FILE_SECTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_UNPROTECTED_ZIP_ENTRY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_UNSUPPORTED_SIG_ALG:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_VERIFY_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_ZIP_ENTRY_DIGEST_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_ZIP_ENTRY_NOT_SIGNED:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum JAR_SIG_ZIP_ENTRY_SIGNERS_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum MALFORMED_APK:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum MIN_SIG_SCHEME_FOR_TARGET_SDK_NOT_MET:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum NO_SIG_FOR_TARGET_SANDBOX_VERSION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_CERTIFICATE_MISMATCH_BETWEEN_SIGNATURE_BLOCK_AND_APK:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_CERT_DIGEST_AND_SIG_BLOCK_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_EXPECTED_DIGEST_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_INVALID_TIMESTAMP:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_MALFORMED_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_MALFORMED_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_MALFORMED_LINEAGE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_MALFORMED_SIGNATURE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_NO_SIGNATURE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_NO_SUPPORTED_SIGNATURE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_POR_CERT_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_POR_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_SIGNATURE_BLOCK_WITHOUT_CERT_DIGEST:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_SIG_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_UNKNOWN_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_UNKNOWN_SIG_ALGORITHM:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum SOURCE_STAMP_VERIFY_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum UNEXPECTED_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_APK_DIGEST_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_MALFORMED_ADDITIONAL_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_MALFORMED_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_MALFORMED_DIGEST:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_MALFORMED_PUBLIC_KEY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_MALFORMED_SIGNATURE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_MALFORMED_SIGNER:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_MALFORMED_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_MISSING_APK_SIG_REFERENCED:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_NO_CERTIFICATES:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_NO_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_NO_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_NO_SUPPORTED_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_PUBLIC_KEY_MISMATCH_BETWEEN_CERTIFICATE_AND_SIGNATURES_RECORD:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_SIG_ALG_MISMATCH_BETWEEN_SIGNATURES_AND_DIGESTS_RECORDS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_UNKNOWN_ADDITIONAL_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_UNKNOWN_APK_SIG_SCHEME_ID:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_UNKNOWN_SIG_ALGORITHM:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V2_SIG_VERIFY_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V31_BLOCK_FOUND_WITHOUT_V3_BLOCK:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V31_BLOCK_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V31_ROTATION_MIN_SDK_ATTR_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V31_ROTATION_MIN_SDK_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V31_ROTATION_TARGETS_DEV_RELEASE_ATTR_ON_V3_SIGNER:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_INCONSISTENT_LINEAGES:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_INCONSISTENT_SDK_VERSIONS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_MAX_SDK_VERSION_MISMATCH_BETWEEN_SIGNER_AND_SIGNED_DATA_RECORD:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_MIN_SDK_VERSION_MISMATCH_BETWEEN_SIGNER_AND_SIGNED_DATA_RECORD:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_MISSING_SDK_VERSIONS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_APK_DIGEST_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_INVALID_SDK_VERSIONS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_MALFORMED_ADDITIONAL_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_MALFORMED_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_MALFORMED_DIGEST:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_MALFORMED_LINEAGE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_MALFORMED_PUBLIC_KEY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_MALFORMED_SIGNATURE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_MALFORMED_SIGNER:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_MALFORMED_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_MULTIPLE_PAST_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_MULTIPLE_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_NO_CERTIFICATES:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_NO_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_NO_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_NO_SUPPORTED_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_PAST_SIGNERS_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_POR_CERT_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_POR_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_PUBLIC_KEY_MISMATCH_BETWEEN_CERTIFICATE_AND_SIGNATURES_RECORD:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_SIG_ALG_MISMATCH_BETWEEN_SIGNATURES_AND_DIGESTS_RECORDS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_UNKNOWN_ADDITIONAL_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_UNKNOWN_SIG_ALGORITHM:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V3_SIG_VERIFY_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_APK_ROOT_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_APK_TREE_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_MALFORMED_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_MALFORMED_PUBLIC_KEY:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_MALFORMED_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_MULTIPLE_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_NO_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_NO_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_NO_SUPPORTED_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_PUBLIC_KEY_MISMATCH_BETWEEN_CERTIFICATE_AND_SIGNATURES_RECORD:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_UNKNOWN_SIG_ALGORITHM:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_V2_V3_DIGESTS_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_V2_V3_SIGNERS_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_VERIFY_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

.field public static final enum V4_SIG_VERSION_NOT_CURRENT:Lcom/android/apksig/ApkVerifier$Issue;


# instance fields
.field private final mFormat:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 141

    .line 1876
    new-instance v1, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v0, v1

    const/4 v2, 0x0

    const-string v3, "No JAR signatures"

    const-string v4, "JAR_SIG_NO_SIGNATURES"

    invoke-direct {v1, v4, v2, v3}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_NO_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1881
    new-instance v2, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v1, v2

    const/4 v3, 0x1

    const-string v4, "No JAR entries covered by JAR signatures"

    const-string v5, "JAR_SIG_NO_SIGNED_ZIP_ENTRIES"

    invoke-direct {v2, v5, v3, v4}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_NO_SIGNED_ZIP_ENTRIES:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1890
    new-instance v3, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v2, v3

    const/4 v4, 0x2

    const-string v5, "Duplicate entry: %1$s"

    const-string v6, "JAR_SIG_DUPLICATE_ZIP_ENTRY"

    invoke-direct {v3, v6, v4, v5}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_DUPLICATE_ZIP_ENTRY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1899
    new-instance v4, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v3, v4

    const/4 v5, 0x3

    const-string v6, "Duplicate section in META-INF/MANIFEST.MF: %1$s"

    const-string v7, "JAR_SIG_DUPLICATE_MANIFEST_SECTION"

    invoke-direct {v4, v7, v5, v6}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_DUPLICATE_MANIFEST_SECTION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1908
    new-instance v5, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v4, v5

    const/4 v6, 0x4

    const-string v7, "Malformed META-INF/MANIFEST.MF: invidual section #%1$d does not have a name"

    const-string v8, "JAR_SIG_UNNNAMED_MANIFEST_SECTION"

    invoke-direct {v5, v8, v6, v7}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_UNNNAMED_MANIFEST_SECTION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1919
    new-instance v6, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v5, v6

    const/4 v7, 0x5

    const-string v8, "Malformed %1$s: invidual section #%2$d does not have a name"

    const-string v9, "JAR_SIG_UNNNAMED_SIG_FILE_SECTION"

    invoke-direct {v6, v9, v7, v8}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_UNNNAMED_SIG_FILE_SECTION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1923
    new-instance v7, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v6, v7

    const/4 v8, 0x6

    const-string v9, "Missing META-INF/MANIFEST.MF"

    const-string v10, "JAR_SIG_NO_MANIFEST"

    invoke-direct {v7, v10, v8, v9}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v7, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_NO_MANIFEST:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1932
    new-instance v8, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v7, v8

    const/4 v9, 0x7

    const-string v10, "%1$s entry referenced by META-INF/MANIFEST.MF not found in the APK"

    const-string v11, "JAR_SIG_MISSING_ZIP_ENTRY_REFERENCED_IN_MANIFEST"

    invoke-direct {v8, v11, v9, v10}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_MISSING_ZIP_ENTRY_REFERENCED_IN_MANIFEST:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1942
    new-instance v9, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v8, v9

    const/16 v10, 0x8

    const-string v11, "No digest for %1$s in META-INF/MANIFEST.MF"

    const-string v12, "JAR_SIG_NO_ZIP_ENTRY_DIGEST_IN_MANIFEST"

    invoke-direct {v9, v12, v10, v11}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v9, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_NO_ZIP_ENTRY_DIGEST_IN_MANIFEST:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1952
    new-instance v10, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v9, v10

    const/16 v11, 0x9

    const-string v12, "No digest for %1$s in %2$s"

    const-string v13, "JAR_SIG_NO_ZIP_ENTRY_DIGEST_IN_SIG_FILE"

    invoke-direct {v10, v13, v11, v12}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v10, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_NO_ZIP_ENTRY_DIGEST_IN_SIG_FILE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1961
    new-instance v11, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v10, v11

    const/16 v12, 0xa

    const-string v13, "%1$s entry not signed"

    const-string v14, "JAR_SIG_ZIP_ENTRY_NOT_SIGNED"

    invoke-direct {v11, v14, v12, v13}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v11, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_ZIP_ENTRY_NOT_SIGNED:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1973
    new-instance v12, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v11, v12

    const/16 v13, 0xb

    const-string v14, "Entries %1$s and %3$s are signed with different sets of signers : <%2$s> vs <%4$s>"

    const-string v15, "JAR_SIG_ZIP_ENTRY_SIGNERS_MISMATCH"

    invoke-direct {v12, v15, v13, v14}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v12, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_ZIP_ENTRY_SIGNERS_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

    .line 1990
    new-instance v13, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v12, v13

    const/16 v14, 0xc

    const-string v15, "%2$s digest of %1$s does not match the digest specified in %3$s. Expected: <%5$s>, actual: <%4$s>"

    move-object/from16 v125, v0

    const-string v0, "JAR_SIG_ZIP_ENTRY_DIGEST_DID_NOT_VERIFY"

    invoke-direct {v13, v0, v14, v15}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v13, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_ZIP_ENTRY_DIGEST_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2005
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v13, v0

    const/16 v14, 0xd

    const-string v15, "%1$s digest of META-INF/MANIFEST.MF main section does not match the digest specified in %2$s. Expected: <%4$s>, actual: <%3$s>"

    move-object/from16 v126, v1

    const-string v1, "JAR_SIG_MANIFEST_MAIN_SECTION_DIGEST_DID_NOT_VERIFY"

    invoke-direct {v0, v1, v14, v15}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_MANIFEST_MAIN_SECTION_DIGEST_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2022
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v14, v0

    const/16 v1, 0xe

    const-string v15, "%2$s digest of META-INF/MANIFEST.MF section for %1$s does not match the digest specified in %3$s. Expected: <%5$s>, actual: <%4$s>"

    move-object/from16 v127, v2

    const-string v2, "JAR_SIG_MANIFEST_SECTION_DIGEST_DID_NOT_VERIFY"

    invoke-direct {v0, v2, v1, v15}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_MANIFEST_SECTION_DIGEST_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2034
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object v15, v0

    const/16 v1, 0xf

    const-string v2, "%1$s does not specify digest of META-INF/MANIFEST.MF. This slows down verification."

    move-object/from16 v128, v3

    const-string v3, "JAR_SIG_NO_MANIFEST_DIGEST_IN_SIG_FILE"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_NO_MANIFEST_DIGEST_IN_SIG_FILE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2046
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v16, v0

    const/16 v1, 0x10

    const-string v2, "APK is signed using APK Signature Scheme v2 but these signatures may be stripped without being detected because %1$s does not contain anti-stripping protections."

    const-string v3, "JAR_SIG_NO_APK_SIG_STRIP_PROTECTION"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_NO_APK_SIG_STRIP_PROTECTION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2059
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v17, v0

    const/16 v1, 0x11

    const-string v2, "Partial JAR signature. Found: %1$s, missing: %2$s"

    const-string v3, "JAR_SIG_MISSING_FILE"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_MISSING_FILE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2071
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v18, v0

    const/16 v1, 0x12

    const-string v2, "Failed to verify JAR signature %1$s against %2$s: %3$s"

    const-string v3, "JAR_SIG_VERIFY_EXCEPTION"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_VERIFY_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2086
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v19, v0

    const/16 v1, 0x13

    const-string v2, "JAR signature %1$s uses digest algorithm %5$s and signature algorithm %6$s which is not supported on API Level(s) %4$s for which this APK is being verified"

    const-string v3, "JAR_SIG_UNSUPPORTED_SIG_ALG"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_UNSUPPORTED_SIG_ALG:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2099
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v20, v0

    const/16 v1, 0x14

    const-string v2, "Failed to parse JAR signature %1$s: %2$s"

    const-string v3, "JAR_SIG_PARSE_EXCEPTION"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_PARSE_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2110
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v21, v0

    const/16 v1, 0x15

    const-string v2, "Malformed certificate in JAR signature %1$s: %2$s"

    const-string v3, "JAR_SIG_MALFORMED_CERTIFICATE"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_MALFORMED_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2121
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v22, v0

    const/16 v1, 0x16

    const-string v2, "JAR signature %1$s did not verify against %2$s"

    const-string v3, "JAR_SIG_DID_NOT_VERIFY"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2130
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v23, v0

    const/16 v1, 0x17

    const-string v2, "JAR signature %1$s contains no signers"

    const-string v3, "JAR_SIG_NO_SIGNERS"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_NO_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2140
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v24, v0

    const/16 v1, 0x18

    const-string v2, "Duplicate section in %1$s: %2$s"

    const-string v3, "JAR_SIG_DUPLICATE_SIG_FILE_SECTION"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_DUPLICATE_SIG_FILE_SECTION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2150
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v25, v0

    const/16 v1, 0x19

    const-string v2, "Malformed %1$s: missing Signature-Version attribute"

    const-string v3, "JAR_SIG_MISSING_VERSION_ATTR_IN_SIG_FILE"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_MISSING_VERSION_ATTR_IN_SIG_FILE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2161
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v26, v0

    const/16 v1, 0x1a

    const-string v2, "JAR signature %1$s references unknown APK signature scheme ID: %2$d"

    const-string v3, "JAR_SIG_UNKNOWN_APK_SIG_SCHEME_ID"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_UNKNOWN_APK_SIG_SCHEME_ID:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2175
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v27, v0

    const/16 v1, 0x1b

    const-string v2, "JAR signature %1$s indicates the APK is signed using %3$s but no such signature was found. Signature stripped?"

    const-string v3, "JAR_SIG_MISSING_APK_SIG_REFERENCED"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_MISSING_APK_SIG_REFERENCED:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2187
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v28, v0

    const/16 v1, 0x1c

    const-string v2, "%1$s not protected by signature. Unauthorized modifications to this JAR entry will not be detected. Delete or move the entry outside of META-INF/."

    const-string v3, "JAR_SIG_UNPROTECTED_ZIP_ENTRY"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_UNPROTECTED_ZIP_ENTRY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2196
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v29, v0

    const/16 v1, 0x1d

    const-string v2, "No JAR signature from this signer"

    const-string v3, "JAR_SIG_MISSING"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->JAR_SIG_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2206
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v30, v0

    const/16 v1, 0x1e

    const-string v2, "Missing APK Signature Scheme v2 signature required for target sandbox version %1$d"

    const-string v3, "NO_SIG_FOR_TARGET_SANDBOX_VERSION"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->NO_SIG_FOR_TARGET_SANDBOX_VERSION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2219
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v31, v0

    const/16 v1, 0x1f

    const-string v2, "Target SDK version %1$d requires a minimum of signature scheme v%2$d; the APK is not signed with this or a later signature scheme"

    const-string v3, "MIN_SIG_SCHEME_FOR_TARGET_SDK_NOT_MET"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->MIN_SIG_SCHEME_FOR_TARGET_SDK_NOT_MET:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2228
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v32, v0

    const/16 v1, 0x20

    const-string v2, "No APK Signature Scheme v2 signature from this signer"

    const-string v3, "V2_SIG_MISSING"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2233
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v33, v0

    const-string v1, "V2_SIG_MALFORMED_SIGNERS"

    const/16 v2, 0x21

    const-string v3, "Malformed list of signers"

    invoke-direct {v0, v1, v2, v3}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_MALFORMED_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2239
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v34, v0

    const-string v1, "V2_SIG_MALFORMED_SIGNER"

    const/16 v2, 0x22

    move-object/from16 v129, v4

    const-string v4, "Malformed signer block"

    invoke-direct {v0, v1, v2, v4}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_MALFORMED_SIGNER:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2249
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v35, v0

    const-string v1, "V2_SIG_MALFORMED_PUBLIC_KEY"

    const/16 v2, 0x23

    move-object/from16 v130, v5

    const-string v5, "Malformed public key: %1$s"

    invoke-direct {v0, v1, v2, v5}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_MALFORMED_PUBLIC_KEY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2262
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v36, v0

    const-string v1, "V2_SIG_MALFORMED_CERTIFICATE"

    const/16 v2, 0x24

    move-object/from16 v131, v6

    const-string v6, "Malformed certificate #%2$d: %3$s"

    invoke-direct {v0, v1, v2, v6}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_MALFORMED_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2272
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v37, v0

    const/16 v1, 0x25

    const-string v2, "Malformed APK Signature Scheme v2 signature record #%1$d"

    move-object/from16 v132, v7

    const-string v7, "V2_SIG_MALFORMED_SIGNATURE"

    invoke-direct {v0, v7, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_MALFORMED_SIGNATURE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2282
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v38, v0

    const/16 v1, 0x26

    const-string v2, "Malformed APK Signature Scheme v2 digest record #%1$d"

    const-string v7, "V2_SIG_MALFORMED_DIGEST"

    invoke-direct {v0, v7, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_MALFORMED_DIGEST:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2291
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v39, v0

    const-string v1, "V2_SIG_MALFORMED_ADDITIONAL_ATTRIBUTE"

    const/16 v2, 0x27

    const-string v7, "Malformed additional attribute #%1$d"

    invoke-direct {v0, v1, v2, v7}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_MALFORMED_ADDITIONAL_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2301
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v40, v0

    const/16 v1, 0x28

    const-string v2, "APK Signature Scheme v2 signer: %1$s references unknown APK signature scheme ID: %2$d"

    move-object/from16 v133, v8

    const-string v8, "V2_SIG_UNKNOWN_APK_SIG_SCHEME_ID"

    invoke-direct {v0, v8, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_UNKNOWN_APK_SIG_SCHEME_ID:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2315
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v41, v0

    const/16 v1, 0x29

    const-string v2, "APK Signature Scheme v2 signature %1$s indicates the APK is signed using %2$s but no such signature was found. Signature stripped?"

    const-string v8, "V2_SIG_MISSING_APK_SIG_REFERENCED"

    invoke-direct {v0, v8, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_MISSING_APK_SIG_REFERENCED:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2322
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v42, v0

    const/16 v1, 0x2a

    const-string v2, "No signers in APK Signature Scheme v2 signature"

    const-string v8, "V2_SIG_NO_SIGNERS"

    invoke-direct {v0, v8, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_NO_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2332
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v43, v0

    const-string v1, "V2_SIG_UNKNOWN_SIG_ALGORITHM"

    const/16 v2, 0x2b

    const-string v8, "Unknown signature algorithm: %1$#x"

    invoke-direct {v0, v1, v2, v8}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_UNKNOWN_SIG_ALGORITHM:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2341
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v44, v0

    const-string v1, "V2_SIG_UNKNOWN_ADDITIONAL_ATTRIBUTE"

    const/16 v2, 0x2c

    move-object/from16 v134, v9

    const-string v9, "Unknown additional attribute: ID %1$#x"

    invoke-direct {v0, v1, v2, v9}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_UNKNOWN_ADDITIONAL_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2352
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v45, v0

    const-string v1, "V2_SIG_VERIFY_EXCEPTION"

    const/16 v2, 0x2d

    move-object/from16 v135, v10

    const-string v10, "Failed to verify %1$s signature: %2$s"

    invoke-direct {v0, v1, v2, v10}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_VERIFY_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2361
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v46, v0

    const-string v1, "V2_SIG_DID_NOT_VERIFY"

    const/16 v2, 0x2e

    move-object/from16 v136, v11

    const-string v11, "%1$s signature over signed-data did not verify"

    invoke-direct {v0, v1, v2, v11}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2366
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v47, v0

    const-string v1, "V2_SIG_NO_SIGNATURES"

    const/16 v2, 0x2f

    move-object/from16 v137, v12

    const-string v12, "No signatures"

    invoke-direct {v0, v1, v2, v12}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_NO_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2371
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v48, v0

    const/16 v1, 0x30

    const-string v2, "No supported signatures: %1$s"

    move-object/from16 v138, v13

    const-string v13, "V2_SIG_NO_SUPPORTED_SIGNATURES"

    invoke-direct {v0, v13, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_NO_SUPPORTED_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2376
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v49, v0

    const-string v1, "V2_SIG_NO_CERTIFICATES"

    const/16 v2, 0x31

    const-string v13, "No certificates"

    invoke-direct {v0, v1, v2, v13}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_NO_CERTIFICATES:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2387
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v50, v0

    const-string v1, "V2_SIG_PUBLIC_KEY_MISMATCH_BETWEEN_CERTIFICATE_AND_SIGNATURES_RECORD"

    const/16 v2, 0x32

    move-object/from16 v139, v14

    const-string v14, "Public key mismatch between certificate and signature record: <%1$s> vs <%2$s>"

    invoke-direct {v0, v1, v2, v14}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_PUBLIC_KEY_MISMATCH_BETWEEN_CERTIFICATE_AND_SIGNATURES_RECORD:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2399
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v51, v0

    const-string v1, "V2_SIG_SIG_ALG_MISMATCH_BETWEEN_SIGNATURES_AND_DIGESTS_RECORDS"

    const/16 v2, 0x33

    move-object/from16 v140, v15

    const-string v15, "Signature algorithms mismatch between signatures and digests records: %1$s vs %2$s"

    invoke-direct {v0, v1, v2, v15}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_SIG_ALG_MISMATCH_BETWEEN_SIGNATURES_AND_DIGESTS_RECORDS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2413
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v52, v0

    const-string v1, "V2_SIG_APK_DIGEST_DID_NOT_VERIFY"

    const/16 v2, 0x34

    move-object/from16 v76, v15

    const-string v15, "APK integrity check failed. %1$s digest mismatch. Expected: <%2$s>, actual: <%3$s>"

    invoke-direct {v0, v1, v2, v15}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V2_SIG_APK_DIGEST_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2420
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v53, v0

    const-string v1, "V3_SIG_MALFORMED_SIGNERS"

    const/16 v2, 0x35

    invoke-direct {v0, v1, v2, v3}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_MALFORMED_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2426
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v54, v0

    const-string v1, "V3_SIG_MALFORMED_SIGNER"

    const/16 v2, 0x36

    invoke-direct {v0, v1, v2, v4}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_MALFORMED_SIGNER:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2436
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v55, v0

    const-string v1, "V3_SIG_MALFORMED_PUBLIC_KEY"

    const/16 v2, 0x37

    invoke-direct {v0, v1, v2, v5}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_MALFORMED_PUBLIC_KEY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2449
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v56, v0

    const-string v1, "V3_SIG_MALFORMED_CERTIFICATE"

    const/16 v2, 0x38

    invoke-direct {v0, v1, v2, v6}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_MALFORMED_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2459
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v57, v0

    const/16 v1, 0x39

    const-string v2, "Malformed APK Signature Scheme v3 signature record #%1$d"

    const-string v3, "V3_SIG_MALFORMED_SIGNATURE"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_MALFORMED_SIGNATURE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2469
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v58, v0

    const/16 v1, 0x3a

    const-string v2, "Malformed APK Signature Scheme v3 digest record #%1$d"

    const-string v3, "V3_SIG_MALFORMED_DIGEST"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_MALFORMED_DIGEST:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2478
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v59, v0

    const-string v1, "V3_SIG_MALFORMED_ADDITIONAL_ATTRIBUTE"

    const/16 v2, 0x3b

    invoke-direct {v0, v1, v2, v7}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_MALFORMED_ADDITIONAL_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2483
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v60, v0

    const/16 v1, 0x3c

    const-string v2, "No signers in APK Signature Scheme v3 signature"

    const-string v3, "V3_SIG_NO_SIGNERS"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_NO_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2489
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v61, v0

    const/16 v1, 0x3d

    const-string v2, "Multiple APK Signature Scheme v3 signatures found for a single  platform version."

    const-string v3, "V3_SIG_MULTIPLE_SIGNERS"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_MULTIPLE_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2496
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v62, v0

    const/16 v1, 0x3e

    const-string v2, "Multiple signatures found for pre-v3 signing with an APK  Signature Scheme v3 signer.  Only one allowed."

    const-string v3, "V3_SIG_MULTIPLE_PAST_SIGNERS"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_MULTIPLE_PAST_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2503
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v63, v0

    const/16 v1, 0x3f

    const-string v2, "v3 signer differs from v1/v2 signer without proper signing certificate lineage."

    const-string v3, "V3_SIG_PAST_SIGNERS_MISMATCH"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_PAST_SIGNERS_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2514
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v64, v0

    const-string v1, "V3_SIG_UNKNOWN_SIG_ALGORITHM"

    const/16 v2, 0x40

    invoke-direct {v0, v1, v2, v8}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_UNKNOWN_SIG_ALGORITHM:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2523
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v65, v0

    const-string v1, "V3_SIG_UNKNOWN_ADDITIONAL_ATTRIBUTE"

    const/16 v2, 0x41

    invoke-direct {v0, v1, v2, v9}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_UNKNOWN_ADDITIONAL_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2534
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v66, v0

    const-string v1, "V3_SIG_VERIFY_EXCEPTION"

    const/16 v2, 0x42

    invoke-direct {v0, v1, v2, v10}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_VERIFY_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2545
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v67, v0

    const/16 v1, 0x43

    const-string v2, "Invalid SDK Version parameter(s) encountered in APK Signature scheme v3 signature: minSdkVersion %1$s maxSdkVersion: %2$s"

    const-string v3, "V3_SIG_INVALID_SDK_VERSIONS"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_INVALID_SDK_VERSIONS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2555
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v68, v0

    const-string v1, "V3_SIG_DID_NOT_VERIFY"

    const/16 v2, 0x44

    invoke-direct {v0, v1, v2, v11}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2560
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v69, v0

    const-string v1, "V3_SIG_NO_SIGNATURES"

    const/16 v2, 0x45

    invoke-direct {v0, v1, v2, v12}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_NO_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2565
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v70, v0

    const/16 v1, 0x46

    const-string v2, "No supported signatures"

    const-string v3, "V3_SIG_NO_SUPPORTED_SIGNATURES"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_NO_SUPPORTED_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2570
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v71, v0

    const-string v1, "V3_SIG_NO_CERTIFICATES"

    const/16 v2, 0x47

    invoke-direct {v0, v1, v2, v13}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_NO_CERTIFICATES:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2581
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v72, v0

    const/16 v1, 0x48

    const-string v2, "minSdkVersion mismatch between signed data and signature record: <%1$s> vs <%2$s>"

    const-string v3, "V3_MIN_SDK_VERSION_MISMATCH_BETWEEN_SIGNER_AND_SIGNED_DATA_RECORD"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_MIN_SDK_VERSION_MISMATCH_BETWEEN_SIGNER_AND_SIGNED_DATA_RECORD:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2594
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v73, v0

    const/16 v1, 0x49

    const-string v2, "maxSdkVersion mismatch between signed data and signature record: <%1$s> vs <%2$s>"

    const-string v3, "V3_MAX_SDK_VERSION_MISMATCH_BETWEEN_SIGNER_AND_SIGNED_DATA_RECORD"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_MAX_SDK_VERSION_MISMATCH_BETWEEN_SIGNER_AND_SIGNED_DATA_RECORD:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2607
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v74, v0

    const-string v1, "V3_SIG_PUBLIC_KEY_MISMATCH_BETWEEN_CERTIFICATE_AND_SIGNATURES_RECORD"

    const/16 v2, 0x4a

    invoke-direct {v0, v1, v2, v14}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_PUBLIC_KEY_MISMATCH_BETWEEN_CERTIFICATE_AND_SIGNATURES_RECORD:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2619
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v75, v0

    const-string v1, "V3_SIG_SIG_ALG_MISMATCH_BETWEEN_SIGNATURES_AND_DIGESTS_RECORDS"

    const/16 v2, 0x4b

    move-object/from16 v3, v76

    invoke-direct {v0, v1, v2, v3}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_SIG_ALG_MISMATCH_BETWEEN_SIGNATURES_AND_DIGESTS_RECORDS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2633
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v76, v0

    const-string v1, "V3_SIG_APK_DIGEST_DID_NOT_VERIFY"

    const/16 v2, 0x4c

    invoke-direct {v0, v1, v2, v15}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_APK_DIGEST_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2641
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v77, v0

    const/16 v1, 0x4d

    const-string v2, "SigningCertificateLineage attribute containd a proof-of-rotation record with signature(s) that did not verify."

    const-string v3, "V3_SIG_POR_DID_NOT_VERIFY"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_POR_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2648
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v78, v0

    const/16 v1, 0x4e

    const-string v2, "Failed to parse the SigningCertificateLineage structure in the APK Signature Scheme v3 signature\'s additional attributes section."

    const-string v3, "V3_SIG_MALFORMED_LINEAGE"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_MALFORMED_LINEAGE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2655
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v79, v0

    const-string v1, "V3_SIG_POR_CERT_MISMATCH"

    const/16 v2, 0x4f

    const-string v3, "APK signing certificate differs from the associated certificate found in the signer\'s SigningCertificateLineage."

    invoke-direct {v0, v1, v2, v3}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_SIG_POR_CERT_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2665
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v80, v0

    const/16 v1, 0x50

    const-string v2, "APK Signature Scheme v3 signers supported min/max SDK versions are not continuous."

    const-string v4, "V3_INCONSISTENT_SDK_VERSIONS"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_INCONSISTENT_SDK_VERSIONS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2676
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v81, v0

    const/16 v1, 0x51

    const-string v2, "APK Signature Scheme v3 signers supported min/max SDK versions do not cover the entire desired range.  Found min:  %1$s max %2$s"

    const-string v4, "V3_MISSING_SDK_VERSIONS"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_MISSING_SDK_VERSIONS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2684
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v82, v0

    const/16 v1, 0x52

    const-string v2, "SigningCertificateLineages targeting different platform versions using APK Signature Scheme v3 are not all a part of the same overall lineage."

    const-string v4, "V3_INCONSISTENT_LINEAGES"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V3_INCONSISTENT_LINEAGES:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2695
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v83, v0

    const/16 v1, 0x53

    const-string v2, "The v3 signer indicates key rotation should be supported starting from SDK version %1$s, but a v3.1 block was not found"

    const-string v4, "V31_BLOCK_MISSING"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V31_BLOCK_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2708
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v84, v0

    const/16 v1, 0x54

    const-string v2, "The v3 signer indicates key rotation should be supported starting from SDK version %1$s, but the v3.1 block targets %2$s for rotation"

    const-string v4, "V31_ROTATION_MIN_SDK_MISMATCH"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V31_ROTATION_MIN_SDK_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2720
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v85, v0

    const/16 v1, 0x55

    const-string v2, "APK supports key rotation starting from SDK version %1$s, but the v3 signer does not contain the attribute to detect if this signature is stripped"

    const-string v4, "V31_ROTATION_MIN_SDK_ATTR_MISSING"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V31_ROTATION_MIN_SDK_ATTR_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2729
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v86, v0

    const/16 v1, 0x56

    const-string v2, "The APK contains a v3.1 signing block without a v3.0 base block"

    const-string v4, "V31_BLOCK_FOUND_WITHOUT_V3_BLOCK"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V31_BLOCK_FOUND_WITHOUT_V3_BLOCK:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2738
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v87, v0

    const/16 v1, 0x57

    const-string v2, "The rotation-targets-dev-release attribute is only supported on v3.1 signers; this attribute will be ignored by the platform in a v3.0 signer"

    const-string v4, "V31_ROTATION_TARGETS_DEV_RELEASE_ATTR_ON_V3_SIGNER"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V31_ROTATION_TARGETS_DEV_RELEASE_ATTR_ON_V3_SIGNER:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2749
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v88, v0

    const/16 v1, 0x58

    const-string v2, "APK Signing Block contains unknown entry: ID %1$#x"

    const-string v4, "APK_SIG_BLOCK_UNKNOWN_ENTRY_ID"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->APK_SIG_BLOCK_UNKNOWN_ENTRY_ID:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2759
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v89, v0

    const/16 v1, 0x59

    const-string v2, "V4 signature has malformed signer block"

    const-string v4, "V4_SIG_MALFORMED_SIGNERS"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_MALFORMED_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2770
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v90, v0

    const/16 v1, 0x5a

    const-string v2, "V4 signature has unknown signing algorithm: %1$#x"

    const-string v4, "V4_SIG_UNKNOWN_SIG_ALGORITHM"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_UNKNOWN_SIG_ALGORITHM:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2776
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v91, v0

    const/16 v1, 0x5b

    const-string v2, "V4 signature has no signature found"

    const-string v4, "V4_SIG_NO_SIGNATURES"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_NO_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2783
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v92, v0

    const/16 v1, 0x5c

    const-string v2, "V4 signature has no supported signature"

    const-string v4, "V4_SIG_NO_SUPPORTED_SIGNATURES"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_NO_SUPPORTED_SIGNATURES:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2793
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v93, v0

    const-string v1, "V4_SIG_DID_NOT_VERIFY"

    const/16 v2, 0x5d

    invoke-direct {v0, v1, v2, v11}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2804
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v94, v0

    const-string v1, "V4_SIG_VERIFY_EXCEPTION"

    const/16 v2, 0x5e

    invoke-direct {v0, v1, v2, v10}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_VERIFY_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2814
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v95, v0

    const-string v1, "V4_SIG_MALFORMED_PUBLIC_KEY"

    const/16 v2, 0x5f

    invoke-direct {v0, v1, v2, v5}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_MALFORMED_PUBLIC_KEY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2827
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v96, v0

    const/16 v1, 0x60

    const-string v2, "V4 signature has malformed certificate"

    const-string v4, "V4_SIG_MALFORMED_CERTIFICATE"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_MALFORMED_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2833
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v97, v0

    const/16 v1, 0x61

    const-string v2, "V4 signature has no certificate"

    const-string v4, "V4_SIG_NO_CERTIFICATE"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_NO_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2844
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v98, v0

    const/16 v1, 0x62

    const-string v2, "V4 signature has mismatched certificate and signature: <%1$s> vs <%2$s>"

    const-string v4, "V4_SIG_PUBLIC_KEY_MISMATCH_BETWEEN_CERTIFICATE_AND_SIGNATURES_RECORD"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_PUBLIC_KEY_MISMATCH_BETWEEN_CERTIFICATE_AND_SIGNATURES_RECORD:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2857
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v99, v0

    const/16 v1, 0x63

    const-string v2, "V4 signature\'s hash tree root (content digest) did not verity"

    const-string v4, "V4_SIG_APK_ROOT_DID_NOT_VERIFY"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_APK_ROOT_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2870
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v100, v0

    const/16 v1, 0x64

    const-string v2, "V4 signature\'s hash tree did not verity"

    const-string v4, "V4_SIG_APK_TREE_DID_NOT_VERIFY"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_APK_TREE_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2876
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v101, v0

    const/16 v1, 0x65

    const-string v2, "V4 signature only supports one signer"

    const-string v4, "V4_SIG_MULTIPLE_SIGNERS"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_MULTIPLE_SIGNERS:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2883
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v102, v0

    const/16 v1, 0x66

    const-string v2, "V4 signature and V2/V3 signature have mismatched certificates"

    const-string v4, "V4_SIG_V2_V3_SIGNERS_MISMATCH"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_V2_V3_SIGNERS_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2886
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v103, v0

    const/16 v1, 0x67

    const-string v2, "V4 signature and V2/V3 signature have mismatched digests"

    const-string v4, "V4_SIG_V2_V3_DIGESTS_MISMATCH"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_V2_V3_DIGESTS_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2893
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v104, v0

    const/16 v1, 0x68

    const-string v2, "V4 signature format version %1$d is different from the tool\'s current version %2$d"

    const-string v4, "V4_SIG_VERSION_NOT_CURRENT"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->V4_SIG_VERSION_NOT_CURRENT:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2901
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v105, v0

    const/16 v1, 0x69

    const-string v2, "Neither the source stamp certificate digest file nor the signature block are present in the APK"

    const-string v4, "SOURCE_STAMP_CERT_DIGEST_AND_SIG_BLOCK_MISSING"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_CERT_DIGEST_AND_SIG_BLOCK_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2906
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v106, v0

    const/16 v1, 0x6a

    const-string v2, "No SourceStamp signature"

    const-string v4, "SOURCE_STAMP_SIG_MISSING"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_SIG_MISSING:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2915
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v107, v0

    const/16 v1, 0x6b

    const-string v2, "Malformed certificate: %1$s"

    const-string v4, "SOURCE_STAMP_MALFORMED_CERTIFICATE"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_MALFORMED_CERTIFICATE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2918
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v108, v0

    const/16 v1, 0x6c

    const-string v2, "Malformed SourceStamp signature"

    const-string v4, "SOURCE_STAMP_MALFORMED_SIGNATURE"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_MALFORMED_SIGNATURE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2927
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v109, v0

    const-string v1, "SOURCE_STAMP_UNKNOWN_SIG_ALGORITHM"

    const/16 v2, 0x6d

    invoke-direct {v0, v1, v2, v8}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_UNKNOWN_SIG_ALGORITHM:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2937
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v110, v0

    const-string v1, "SOURCE_STAMP_VERIFY_EXCEPTION"

    const/16 v2, 0x6e

    invoke-direct {v0, v1, v2, v10}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_VERIFY_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2946
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v111, v0

    const-string v1, "SOURCE_STAMP_DID_NOT_VERIFY"

    const/16 v2, 0x6f

    invoke-direct {v0, v1, v2, v11}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2949
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v112, v0

    const/16 v1, 0x70

    const-string v2, "No signature"

    const-string v4, "SOURCE_STAMP_NO_SIGNATURE"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_NO_SIGNATURE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2960
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v113, v0

    const/16 v1, 0x71

    const-string v2, "Signature(s) {%1$s} not supported: %2$s"

    const-string v4, "SOURCE_STAMP_NO_SUPPORTED_SIGNATURE"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_NO_SUPPORTED_SIGNATURE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2973
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v114, v0

    const/16 v1, 0x72

    const-string v2, "Certificate mismatch between SourceStamp block in APK signing block and SourceStamp file in APK: <%1$s> vs <%2$s>"

    const-string v4, "SOURCE_STAMP_CERTIFICATE_MISMATCH_BETWEEN_SIGNATURE_BLOCK_AND_APK"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_CERTIFICATE_MISMATCH_BETWEEN_SIGNATURE_BLOCK_AND_APK:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2981
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v115, v0

    const/16 v1, 0x73

    const-string v2, "A source stamp signature block was found without a corresponding certificate digest in the APK"

    const-string v4, "SOURCE_STAMP_SIGNATURE_BLOCK_WITHOUT_CERT_DIGEST"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_SIGNATURE_BLOCK_WITHOUT_CERT_DIGEST:Lcom/android/apksig/ApkVerifier$Issue;

    .line 2993
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v116, v0

    const/16 v1, 0x74

    const-string v2, "The source stamp certificate digest in the APK, %1$s, does not match the expected digest, %2$s"

    const-string v4, "SOURCE_STAMP_EXPECTED_DIGEST_MISMATCH"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_EXPECTED_DIGEST_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

    .line 3004
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v117, v0

    const/16 v1, 0x75

    const-string v2, "Malformed stamp attribute #%1$d"

    const-string v4, "SOURCE_STAMP_MALFORMED_ATTRIBUTE"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_MALFORMED_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 3013
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v118, v0

    const/16 v1, 0x76

    const-string v2, "Unknown stamp attribute: ID %1$#x"

    const-string v4, "SOURCE_STAMP_UNKNOWN_ATTRIBUTE"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_UNKNOWN_ATTRIBUTE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 3019
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v119, v0

    const/16 v1, 0x77

    const-string v2, "Failed to parse the SigningCertificateLineage structure in the source stamp attributes section."

    const-string v4, "SOURCE_STAMP_MALFORMED_LINEAGE"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_MALFORMED_LINEAGE:Lcom/android/apksig/ApkVerifier$Issue;

    .line 3026
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v120, v0

    const-string v1, "SOURCE_STAMP_POR_CERT_MISMATCH"

    const/16 v2, 0x78

    invoke-direct {v0, v1, v2, v3}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_POR_CERT_MISMATCH:Lcom/android/apksig/ApkVerifier$Issue;

    .line 3034
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v121, v0

    const/16 v1, 0x79

    const-string v2, "Source stamp SigningCertificateLineage attribute contains a proof-of-rotation record with signature(s) that did not verify."

    const-string v3, "SOURCE_STAMP_POR_DID_NOT_VERIFY"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_POR_DID_NOT_VERIFY:Lcom/android/apksig/ApkVerifier$Issue;

    .line 3043
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v122, v0

    const/16 v1, 0x7a

    const-string v2, "The source stamp timestamp attribute has an invalid value: %1$d"

    const-string v3, "SOURCE_STAMP_INVALID_TIMESTAMP"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->SOURCE_STAMP_INVALID_TIMESTAMP:Lcom/android/apksig/ApkVerifier$Issue;

    .line 3053
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v123, v0

    const/16 v1, 0x7b

    const-string v2, "Malformed APK; the following exception was caught when attempting to parse the APK: %1$s"

    const-string v3, "MALFORMED_APK"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->MALFORMED_APK:Lcom/android/apksig/ApkVerifier$Issue;

    .line 3064
    new-instance v0, Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v124, v0

    const/16 v1, 0x7c

    const-string v2, "An unexpected exception was caught when verifying the signature: %1$s"

    const-string v3, "UNEXPECTED_EXCEPTION"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/ApkVerifier$Issue;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->UNEXPECTED_EXCEPTION:Lcom/android/apksig/ApkVerifier$Issue;

    move-object/from16 v0, v125

    move-object/from16 v1, v126

    move-object/from16 v2, v127

    move-object/from16 v3, v128

    move-object/from16 v4, v129

    move-object/from16 v5, v130

    move-object/from16 v6, v131

    move-object/from16 v7, v132

    move-object/from16 v8, v133

    move-object/from16 v9, v134

    move-object/from16 v10, v135

    move-object/from16 v11, v136

    move-object/from16 v12, v137

    move-object/from16 v13, v138

    move-object/from16 v14, v139

    move-object/from16 v15, v140

    .line 1871
    filled-new-array/range {v0 .. v124}, [Lcom/android/apksig/ApkVerifier$Issue;

    move-result-object v0

    sput-object v0, Lcom/android/apksig/ApkVerifier$Issue;->$VALUES:[Lcom/android/apksig/ApkVerifier$Issue;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            "$enum$name",
            "$enum$ordinal",
            "format"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 3069
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 3070
    iput-object p3, p0, Lcom/android/apksig/ApkVerifier$Issue;->mFormat:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$2100(Lcom/android/apksig/ApkVerifier$Issue;)Ljava/lang/String;
    .locals 0

    .line 1871
    iget-object p0, p0, Lcom/android/apksig/ApkVerifier$Issue;->mFormat:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/android/apksig/ApkVerifier$Issue;)Ljava/lang/String;
    .locals 0

    .line 1871
    invoke-direct {p0}, Lcom/android/apksig/ApkVerifier$Issue;->getFormat()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getFormat()Ljava/lang/String;
    .locals 0

    .line 3078
    iget-object p0, p0, Lcom/android/apksig/ApkVerifier$Issue;->mFormat:Ljava/lang/String;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/apksig/ApkVerifier$Issue;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 1871
    const-class v0, Lcom/android/apksig/ApkVerifier$Issue;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/apksig/ApkVerifier$Issue;

    return-object p0
.end method

.method public static values()[Lcom/android/apksig/ApkVerifier$Issue;
    .locals 1

    .line 1871
    sget-object v0, Lcom/android/apksig/ApkVerifier$Issue;->$VALUES:[Lcom/android/apksig/ApkVerifier$Issue;

    invoke-virtual {v0}, [Lcom/android/apksig/ApkVerifier$Issue;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/apksig/ApkVerifier$Issue;

    return-object v0
.end method
