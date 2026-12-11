package model.bo;

import model.bean.Account;
import model.dao.AccountDAO;

import java.sql.SQLException;
import java.util.Locale;
import java.util.regex.Pattern;

public final class AuthBO {
    private static final String LOCAL_PART = "[a-z0-9!#$%&'*+/=?^_`{|}~-]+";
    private static final String DOMAIN_LABEL = "[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?";
    private static final Pattern EMAIL = Pattern.compile(
            LOCAL_PART + "(?:[.]" + LOCAL_PART + ")*@" + DOMAIN_LABEL + "(?:[.]" + DOMAIN_LABEL + ")+");

    private final AccountDAO accounts = new AccountDAO();

    public void register(String fullName, String email, String password, String confirmation)
            throws BusinessException, SQLException {
        String name = fullName == null ? "" : fullName.strip();
        int nameLength = name.codePointCount(0, name.length());
        if (nameLength < 2 || nameLength > 100) {
            throw new BusinessException(400, "Họ và tên phải có từ 2 đến 100 ký tự.");
        }

        String address = normalizeEmail(email);
        if (!validEmail(address)) {
            throw new BusinessException(400, "Vui lòng nhập địa chỉ email hợp lệ.");
        }
        if (password == null || password.codePointCount(0, password.length()) < 8
                || password.codePointCount(0, password.length()) > 128) {
            throw new BusinessException(400, "Mật khẩu phải có từ 8 đến 128 ký tự.");
        }
        if (!password.equals(confirmation)) {
            throw new BusinessException(400, "Mật khẩu xác nhận không khớp.");
        }

        try {
            accounts.insertUser(name, address, Passwords.hash(password));
        } catch (SQLException ex) {
            if (ex.getErrorCode() == 1062) {
                throw new BusinessException(409, "Email này đã được đăng ký.");
            }
            throw ex;
        }
    }

    public Account login(String email, String password) throws BusinessException, SQLException {
        String address = normalizeEmail(email);
        if (!validEmail(address) || password == null || password.isEmpty()
                || password.codePointCount(0, password.length()) > 128) {
            throw invalidCredentials();
        }

        AccountDAO.Credentials credentials = accounts.findCredentials(address);
        if (!Passwords.verify(password, credentials == null ? null : credentials.passwordHash())) {
            throw invalidCredentials();
        }
        return credentials.account();
    }

    private static String normalizeEmail(String email) {
        return email == null ? "" : email.strip().toLowerCase(Locale.ROOT);
    }

    private static boolean validEmail(String email) {
        return email.length() <= 254 && email.indexOf('@') <= 64 && EMAIL.matcher(email).matches();
    }

    private static BusinessException invalidCredentials() {
        return new BusinessException(400, "Email hoặc mật khẩu không đúng.");
    }
}
