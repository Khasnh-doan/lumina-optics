package com.kinhmat.util;

import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class FixSql {
    public static void main(String[] args) {
        try {
            String path = "sql/kinh_mat.sql";
            String content = Files.readString(Paths.get(path), StandardCharsets.UTF_8);

            // Remove BOM
            if (content.startsWith("\uFEFF")) {
                content = content.substring(1);
            }

            // Re-encode to fix double encoding
            // The file was likely exported as UTF-8 but read as windows-1252 or Cp850
            // natively by cmd
            byte[] bytes = content.getBytes(Charset.forName("Cp850"));
            String fixed = new String(bytes, StandardCharsets.UTF_8);
            System.out.println("Applying Cp850 decoding...");

            // Sometimes it was actually Cp1252, let's just make sure "Kính" looks correct
            if (!fixed.contains("Kính") && !fixed.contains("Mắt")) {
                bytes = content.getBytes(Charset.forName("windows-1252"));
                fixed = new String(bytes, StandardCharsets.UTF_8);
                System.out.println("Fallback to windows-1252 decoding...");
            }

            // Replace image paths: 'KM011.jpg' -> 'images/KM011.jpg'
            Pattern p = Pattern.compile("'([a-zA-Z0-9_\\\\-]+\\\\.(png|jpg|jpeg|gif))'");
            Matcher m = p.matcher(fixed);
            StringBuffer sb = new StringBuffer();
            while (m.find()) {
                String img = m.group(1);
                if (!img.startsWith("images/")) {
                    m.appendReplacement(sb, "'images/" + img + "'");
                } else {
                    m.appendReplacement(sb, "'" + img + "'");
                }
            }
            m.appendTail(sb);
            fixed = sb.toString();

            Files.writeString(Paths.get(path), fixed, StandardCharsets.UTF_8);
            System.out.println("Successfully fixed SQL file!");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
