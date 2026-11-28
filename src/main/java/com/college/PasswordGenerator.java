package com.college;

import org.mindrot.jbcrypt.BCrypt;

/**
 * Run this helper to generate a BCrypt hash for a test password.
 * Copy the printed hash into the users.password_hash column.
 */
public class PasswordGenerator {
    public static void main(String[] args) {
        String password = args.length > 0 ? args[0] : "Student@123";
        System.out.println(BCrypt.hashpw(password, BCrypt.gensalt(12)));
    }
}
