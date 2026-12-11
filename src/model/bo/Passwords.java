package model.bo;

import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Arrays;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

final class Passwords {
    private static final int ITERATIONS = 600_000;
    private static final int SALT_BYTES = 16;
    private static final int HASH_BYTES = 32;
    private static final String ALGORITHM = "PBKDF2WithHmacSHA256";
    private static final SecureRandom RANDOM = new SecureRandom();

    private Passwords() {}

    static String hash(String password) {
        byte[] salt = new byte[SALT_BYTES];
        RANDOM.nextBytes(salt);
        return encode(salt) + ":" + encode(derive(password, salt, ITERATIONS)) + ":" + ITERATIONS;
    }

    static boolean verify(String password, String encoded) {
        if (encoded == null) {
            // Chạy cùng công việc băm khi email chưa được đăng ký.
            derive(password, new byte[SALT_BYTES], ITERATIONS);
            return false;
        }

        String[] parts = encoded.split(":", -1);
        if (parts.length != 3) {
            return false;
        }
        try {
            byte[] salt = Base64.getDecoder().decode(parts[0]);
            byte[] expected = Base64.getDecoder().decode(parts[1]);
            int iterations = Integer.parseInt(parts[2]);
            if (salt.length != SALT_BYTES || expected.length != HASH_BYTES
                    || iterations < 1 || iterations > 2_000_000) {
                return false;
            }
            return MessageDigest.isEqual(expected, derive(password, salt, iterations));
        } catch (IllegalArgumentException ex) {
            return false;
        }
    }

    private static String encode(byte[] value) {
        return Base64.getEncoder().encodeToString(value);
    }

    private static byte[] derive(String password, byte[] salt, int iterations) {
        char[] characters = password.toCharArray();
        PBEKeySpec specification = new PBEKeySpec(characters, salt, iterations, HASH_BYTES * Byte.SIZE);
        try {
            return SecretKeyFactory.getInstance(ALGORITHM).generateSecret(specification).getEncoded();
        } catch (GeneralSecurityException ex) {
            throw new IllegalStateException("Không thể băm mật khẩu.", ex);
        } finally {
            specification.clearPassword();
            Arrays.fill(characters, '\0');
        }
    }
}
