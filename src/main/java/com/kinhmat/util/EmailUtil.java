package com.kinhmat.util;

import jakarta.mail.*;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import java.util.Properties;

public class EmailUtil {

    // Test account (For real project, configure via env or properties)
    private static final String EMAIL = "dtest8895@gmail.com";
    private static final String PASSWORD = "zzyx ybkr oowu tpxk"; // App password for dtest8895@gmail.com

    public static boolean sendEmail(String toAddress, String subject, String messageContent) {
        // BYPASS EMAIL SENDING FOR TESTING
        System.out.println("==================================================");
        System.out.println(">> ĐANG GỬI EMAIL ẢO ĐẾN: " + toAddress);
        System.out.println(">> TIÊU ĐỀ: " + subject);
        System.out.println(">> NỘI DUNG MÃ OTP: ");
        System.out.println(messageContent);
        System.out.println("==================================================");

        return true;
    }
}
