package com.kinhmat.util;

import java.text.NumberFormat;
import java.util.Locale;

public class FormatUtil {
    public static String currency(long amount) {
        return NumberFormat.getNumberInstance(new Locale("vi","VN")).format(amount) + "đ";
    }
}
