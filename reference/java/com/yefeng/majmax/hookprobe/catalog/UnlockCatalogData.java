package com.yefeng.majmax.hookprobe.catalog;

import com.wind.meditor.utils.NodeValue;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Objects;
import java.util.TreeSet;
import java.util.function.Consumer;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
public final class UnlockCatalogData {
    public static final int MAX_DATA_BYTES = 524288;
    public static final int MAX_MANIFEST_BYTES = 16384;
    public static final String[] SECTIONS = {"character", "skin", "title", "item", "loading_image", "emoji", "endings"};

    public static final class Snapshot {
        public final int characterCount;
        public final String manifest;
        public final String payload;
        public final String sha256;
        public final int skinCount;
        public final long version;
        public final String versionName;
        public final String yaml;
        public final String yamlSha256;

        private Snapshot(JSONObject jSONObject, JSONObject jSONObject2, String str, String str2, String str3) throws Exception {
            this.version = jSONObject.getLong("version");
            this.versionName = jSONObject.getString(NodeValue.Manifest.VERSION_NAME);
            this.sha256 = jSONObject.getString("sha256");
            this.yaml = str3;
            this.yamlSha256 = UnlockCatalogData.sha256(str3.getBytes(StandardCharsets.UTF_8));
            this.manifest = str;
            this.payload = str2;
            this.skinCount = jSONObject2.getJSONArray("skin").length();
            this.characterCount = jSONObject2.getJSONArray("character").length();
        }

        public String envelope() throws Exception {
            return new JSONObject().put(NodeValue.Manifest.TAG_NAME, this.manifest).put("payload", this.payload).toString();
        }
    }

    public static JSONObject manifest(String str, int i) throws Exception {
        require(str.getBytes(StandardCharsets.UTF_8).length <= 16384, "清单版本文件过大");
        JSONObject jSONObject = new JSONObject(str);
        require(number(jSONObject.get("schemaVersion"), false) == 1, "清单格式需要更新应用后才能读取");
        require(number(jSONObject.get("version"), false) <= 9007199254740991L, "清单版本无效");
        require(number(jSONObject.get("minModuleVersionCode"), false) <= ((long) i), "此清单需要更新应用后才能使用");
        require("unlock-data.json".equals(jSONObject.getString("dataFile")), "清单数据文件名无效");
        require(jSONObject.getString("sha256").matches("[a-f0-9]{64}"), "清单校验值无效");
        require(number(jSONObject.get("size"), false) <= 524288, "清单数据过大");
        String string = jSONObject.getString(NodeValue.Manifest.VERSION_NAME);
        require((string.trim().isEmpty() || string.length() > 64 || string.contains("\n")) ? false : true, "清单版本名称无效");
        return jSONObject;
    }

    public static Snapshot parse(String str, String str2, int i) throws Exception {
        JSONObject jSONObjectManifest = manifest(str, i);
        byte[] bytes = str2.getBytes(StandardCharsets.UTF_8);
        require(((long) bytes.length) == jSONObjectManifest.getLong("size") && bytes.length <= 524288, "清单数据长度校验失败");
        require(sha256(bytes).equals(jSONObjectManifest.getString("sha256")), "清单数据 SHA-256 校验失败");
        JSONObject jSONObject = new JSONObject(str2);
        final HashSet hashSet = new HashSet();
        Iterator<String> itKeys = jSONObject.keys();
        Objects.requireNonNull(hashSet);
        itKeys.forEachRemaining(new Consumer() { // from class: com.yefeng.majmax.hookprobe.catalog.UnlockCatalogData$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                hashSet.add((String) obj);
            }
        });
        String[] strArr = SECTIONS;
        require(hashSet.equals(new HashSet(Arrays.asList(strArr))), "清单数据栏目不完整或含未知栏目");
        StringBuilder sb = new StringBuilder();
        int length = 0;
        for (String str3 : strArr) {
            sb.append(str3).append(":\n");
            if (!str3.equals("emoji")) {
                JSONArray jSONArray = jSONObject.getJSONArray(str3);
                length += jSONArray.length();
                appendList(sb, jSONArray, "");
            } else {
                JSONObject jSONObject2 = jSONObject.getJSONObject(str3);
                require(jSONObject2.length() > 0 && jSONObject2.length() <= 2000, "表情角色清单长度无效");
                TreeSet treeSet = new TreeSet();
                Iterator<String> itKeys2 = jSONObject2.keys();
                while (itKeys2.hasNext()) {
                    String next = itKeys2.next();
                    require(next.matches("[1-9][0-9]*"), "表情角色 ID 无效");
                    long j = Long.parseLong(next);
                    require(j <= 4294967295L, "表情角色 ID 超出范围");
                    treeSet.add(Long.valueOf(j));
                }
                Iterator it = treeSet.iterator();
                while (it.hasNext()) {
                    long jLongValue = ((Long) it.next()).longValue();
                    JSONArray jSONArray2 = jSONObject2.getJSONArray(Long.toString(jLongValue));
                    length += jSONArray2.length();
                    sb.append("  ").append(jLongValue).append(":\n");
                    appendList(sb, jSONArray2, "  ");
                }
            }
        }
        require(length <= 50000, "清单 ID 数量过多");
        return new Snapshot(jSONObjectManifest, jSONObject, str, str2, sb.toString());
    }

    private static void appendList(StringBuilder sb, JSONArray jSONArray, String str) throws Exception {
        require(jSONArray.length() > 0 && jSONArray.length() <= 50000, "清单列表长度无效");
        HashSet hashSet = new HashSet();
        for (int i = 0; i < jSONArray.length(); i++) {
            long jId = id(jSONArray.get(i));
            require(hashSet.add(Long.valueOf(jId)), "清单包含重复 ID");
            sb.append(str).append("- ").append(jId).append('\n');
        }
    }

    private static long id(Object obj) throws Exception {
        long jNumber = number(obj, false);
        require(jNumber <= 4294967295L, "清单 ID 超出范围");
        return jNumber;
    }

    private static long number(Object obj, boolean z) throws Exception {
        require(obj instanceof Number, "清单数字类型无效");
        String string = obj.toString();
        require(string.matches(z ? "[0-9]+" : "[1-9][0-9]*"), "清单数字无效");
        try {
            return Long.parseLong(string);
        } catch (NumberFormatException unused) {
            throw new IllegalArgumentException("清单数字超出范围");
        }
    }

    public static byte[] readBounded(InputStream inputStream, int i) throws Exception {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[8192];
        while (true) {
            int i2 = inputStream.read(bArr);
            if (i2 != -1) {
                require(byteArrayOutputStream.size() + i2 <= i, "下载内容超过大小限制");
                byteArrayOutputStream.write(bArr, 0, i2);
            } else {
                return byteArrayOutputStream.toByteArray();
            }
        }
    }

    public static String utf8(byte[] bArr) throws Exception {
        return StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).onUnmappableCharacter(CodingErrorAction.REPORT).decode(ByteBuffer.wrap(bArr)).toString();
    }

    public static String sha256(byte[] bArr) throws Exception {
        StringBuilder sb = new StringBuilder();
        for (byte b : MessageDigest.getInstance("SHA-256").digest(bArr)) {
            sb.append(String.format("%02x", Integer.valueOf(b & 255)));
        }
        return sb.toString();
    }

    private static void require(boolean z, String str) {
        if (!z) {
            throw new IllegalArgumentException(str);
        }
    }
}
