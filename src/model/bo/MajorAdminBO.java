package model.bo;

import model.bean.MajorInput;
import model.dao.MajorDAO;

import java.sql.SQLException;
import java.text.Normalizer;
import java.util.Locale;
import java.util.regex.Pattern;

public final class MajorAdminBO {
    private static final Pattern CODE = Pattern.compile("[A-Za-z0-9][A-Za-z0-9._-]{0,19}");
    private final MajorDAO majors = new MajorDAO();

    public int create(MajorInput input) throws BusinessException, SQLException {
        MajorInput validated = validate(input);
        try {
            return majors.insert(validated);
        } catch (SQLException ex) {
            throw translateWriteError(ex);
        }
    }

    public void update(int majorId, MajorInput input) throws BusinessException, SQLException {
        validateId(majorId);
        MajorInput validated = validate(input);
        try {
            if (!majors.update(majorId, validated)) {
                throw missingMajor();
            }
        } catch (SQLException ex) {
            throw translateWriteError(ex);
        }
    }

    public void delete(int majorId) throws BusinessException, SQLException {
        validateId(majorId);
        if (!majors.delete(majorId)) {
            throw missingMajor();
        }
    }

    private static MajorInput validate(MajorInput input) throws BusinessException {
        if (input == null) {
            throw new BusinessException(400, "Vui lòng nhập thông tin ngành đào tạo.");
        }
        String code = required(input.code(), "Mã ngành", 20);
        if (!CODE.matcher(code).matches()) {
            throw new BusinessException(400,
                    "Mã ngành phải bắt đầu bằng chữ hoặc số. Có thể dùng dấu chấm, gạch nối và gạch dưới.");
        }
        if (input.departmentId() <= 0) {
            throw new BusinessException(400, "Vui lòng chọn khoa đào tạo.");
        }
        return new MajorInput(code.toUpperCase(Locale.ROOT), required(input.name(), "Tên ngành", 150),
                input.departmentId(), required(input.summary(), "Giới thiệu ngắn", 500),
                required(input.curriculum(), "Chương trình đào tạo", 4000),
                required(input.knowledge(), "Kiến thức và kỹ năng", 4000),
                required(input.career(), "Cơ hội nghề nghiệp", 4000), input.featured());
    }

    private static String required(String value, String label, int limit) throws BusinessException {
        String clean = value == null ? "" : Normalizer.normalize(value.strip(), Normalizer.Form.NFC);
        if (clean.isEmpty()) {
            throw new BusinessException(400, label + " là thông tin bắt buộc.");
        }
        if (clean.codePointCount(0, clean.length()) > limit) {
            throw new BusinessException(400, label + " được dài tối đa " + limit + " ký tự.");
        }
        return clean;
    }

    private static void validateId(int majorId) throws BusinessException {
        if (majorId <= 0) {
            throw new BusinessException(400, "Mã định danh ngành không hợp lệ.");
        }
    }

    private static BusinessException missingMajor() {
        return new BusinessException(404, "Không tìm thấy ngành đào tạo.");
    }

    private static BusinessException translateWriteError(SQLException ex) throws SQLException {
        return switch (ex.getErrorCode()) {
            case 1062 -> new BusinessException(409, "Mã ngành đã được sử dụng.");
            case 1452 -> new BusinessException(400, "Khoa đào tạo đã chọn không tồn tại.");
            default -> throw ex;
        };
    }
}
