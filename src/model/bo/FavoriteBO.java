package model.bo;

import model.bean.Major;
import model.dao.FavoriteDAO;
import model.dao.MajorDAO;

import java.sql.SQLException;
import java.util.List;

public final class FavoriteBO {
    private final FavoriteDAO favorites = new FavoriteDAO();
    private final MajorDAO majors = new MajorDAO();

    public List<Major> list(int accountId) throws SQLException {
        return majors.findSaved(accountId);
    }

    public boolean contains(int accountId, int majorId) throws SQLException {
        return favorites.contains(accountId, majorId);
    }

    public void save(int accountId, int majorId) throws BusinessException, SQLException {
        try {
            favorites.save(accountId, majorId);
        } catch (SQLException ex) {
            if (ex.getErrorCode() == 1452) {
                throw new BusinessException(404, "Ngành đào tạo hoặc tài khoản không còn tồn tại.");
            }
            throw ex;
        }
    }

    public void remove(int accountId, int majorId) throws SQLException {
        favorites.remove(accountId, majorId);
    }
}
