package com.kinhmat.util;

import jakarta.servlet.http.HttpServletRequest;
import java.nio.charset.StandardCharsets;
import java.util.*;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/**

 */
public class VNPayConfig {

    public static final String vnp_PayUrl = "https://sandbox.vnpayment.vn/paymentv2/vpcpay.html";
    public static final String vnp_TmnCode = "S4CYB2EG";
    public static final String vnp_HashSecret = "WMVZ9U34HSRR1ONYAFUQUDT066NV9MLC";
    public static final String vnp_ApiUrl = "https://sandbox.vnpayment.vn/merchant_webapi/api/transaction";

    /** Tính HMAC-SHA512 – copy từ Config.java chính thức */
    public static String hmacSHA512(final String key, final String data) {
        try {
            if (key == null || data == null)
                throw new NullPointerException();
            final Mac hmac512 = Mac.getInstance("HmacSHA512");
            byte[] hmacKeyBytes = key.getBytes();
            final SecretKeySpec secretKey = new SecretKeySpec(hmacKeyBytes, "HmacSHA512");
            hmac512.init(secretKey);
            byte[] dataBytes = data.getBytes(StandardCharsets.UTF_8);
            byte[] result = hmac512.doFinal(dataBytes);
            StringBuilder sb = new StringBuilder(2 * result.length);
            for (byte b : result)
                sb.append(String.format("%02x", b & 0xff));
            return sb.toString();
        } catch (Exception ex) {
            return "";
        }
    }

    /**
     * Tính chữ ký từ tất cả các field – copy từ Config.hashAllFields() chính thức.
     * fields: Map key=tên tham số, value=giá trị đã URL-encode (US_ASCII).
     */
    public static String hashAllFields(Map<String, String> fields) {
        List<String> fieldNames = new ArrayList<>(fields.keySet());
        Collections.sort(fieldNames);
        StringBuilder sb = new StringBuilder();
        Iterator<String> itr = fieldNames.iterator();
        while (itr.hasNext()) {
            String fieldName = itr.next();
            String fieldValue = fields.get(fieldName);
            if (fieldValue != null && fieldValue.length() > 0) {
                sb.append(fieldName).append("=").append(fieldValue);
            }
            if (itr.hasNext())
                sb.append("&");
        }
        return hmacSHA512(vnp_HashSecret, sb.toString());
    }

    /** Lấy IP client – copy từ Config.getIpAddress() chính thức */
    public static String getIpAddress(HttpServletRequest request) {
        try {
            String ip = request.getHeader("X-FORWARDED-FOR");
            return (ip != null) ? ip : request.getRemoteAddr();
        } catch (Exception e) {
            return "Invalid IP: " + e.getMessage();
        }
    }

    /** Sinh số ngẫu nhiên – copy từ Config.getRandomNumber() chính thức */
    public static String getRandomNumber(int len) {
        Random rnd = new Random();
        String chars = "0123456789";
        StringBuilder sb = new StringBuilder(len);
        for (int i = 0; i < len; i++)
            sb.append(chars.charAt(rnd.nextInt(chars.length())));
        return sb.toString();
    }
}
