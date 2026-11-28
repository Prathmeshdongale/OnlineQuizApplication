package com.quiz.util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordUtil {

    // Work factor for BCrypt (12 is a good balance of security and performance)
    private static final int WORK_FACTOR = 12;

    public static String hashPassword(String plainPassword) {
        return BCrypt.hashpw(plainPassword, BCrypt.gensalt(WORK_FACTOR));
    }

    public static boolean checkPassword(String plainPassword, String hashedPassword) {
        if (plainPassword == null || hashedPassword == null) return false;
        return BCrypt.checkpw(plainPassword, hashedPassword);
    }
}
