package model.bo;

import model.bean.CurriculumProgram;
import model.bean.AdmissionScore;
import model.bean.Department;
import model.bean.Major;
import model.dao.CurriculumDAO;
import model.dao.AdmissionScoreDAO;
import model.dao.DepartmentDAO;
import model.dao.MajorDAO;

import java.sql.SQLException;
import java.text.Normalizer;
import java.util.List;
import java.util.Map;

public final class CatalogBO {
    private final DepartmentDAO departments = new DepartmentDAO();
    private final MajorDAO majors = new MajorDAO();
    private final CurriculumDAO curricula = new CurriculumDAO();
    private final AdmissionScoreDAO admissionScores = new AdmissionScoreDAO();

    public Map<Integer, String> departmentWebsites() {
        // Cùng mã định danh của các khoa trong database/seed.sql.
        return Map.of(1, "https://dut.udn.vn/KhoaCNTT", 2, "https://cokhi.dut.udn.vn/",
                3, "https://dut.udn.vn/KhoaCKGT", 4, "https://dien.dut.udn.vn/",
                5, "https://ete.dut.udn.vn/", 6, "https://dut.udn.vn/KhoaHoa",
                7, "https://dut.udn.vn/KhoaKientruc", 8, "https://fpm.dut.udn.vn/trang-chu",
                9, "https://xaydung.dut.udn.vn/");
    }

    public List<Department> departments() throws SQLException {
        return departments.list();
    }

    public List<Major> majors(String keyword, Integer departmentId) throws BusinessException, SQLException {
        String query = keyword == null ? "" : Normalizer.normalize(keyword.strip(), Normalizer.Form.NFC);
        if (query.codePointCount(0, query.length()) > 100) {
            throw new BusinessException(400, "Từ khóa tìm kiếm được dài tối đa 100 ký tự.");
        }
        if (departmentId != null && departmentId <= 0) {
            throw new BusinessException(400, "Mã khoa không hợp lệ.");
        }
        return majors.search(query, departmentId);
    }

    public List<Major> featuredMajors() throws SQLException {
        return majors.featured();
    }

    public Major major(int id) throws BusinessException, SQLException {
        if (id <= 0) {
            throw new BusinessException(400, "Mã định danh ngành không hợp lệ.");
        }
        Major major = majors.find(id);
        if (major == null) {
            throw new BusinessException(404, "Không tìm thấy ngành đào tạo.");
        }
        return major;
    }

    public List<Integer> curriculumCohorts(int majorId) throws SQLException {
        return curricula.findCompleteCohorts(majorId);
    }

    public List<CurriculumProgram> curricula(int majorId, int cohort) throws SQLException {
        return curricula.findByMajorAndCohort(majorId, cohort).stream()
                .filter(program -> !program.isPartial()).toList();
    }

    public Map<Integer, List<AdmissionScore>> latestAdmissionScores() throws SQLException {
        return admissionScores.findLatest();
    }
}
