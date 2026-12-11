-- Điểm trúng tuyển đại học chính quy năm 2026 của Trường Đại học Bách khoa, Đại học Đà Nẵng.
-- Bảng điểm thi THPT của Đại học Đà Nẵng: https://ts.udn.vn/DHCD/Chinhquy/diemchuan/19567
-- Bảng đối chiếu hai phương thức của Khoa Điện DUT:
-- https://dien.dut.udn.vn/tin-tuc/diem-trung-tuyen-dai-hoc-he-chinh-quy-nam-2026/
-- ĐGTD dùng kết quả thi Đánh giá tư duy của Đại học Bách khoa Hà Nội, quy về thang 30.
-- Chạy sau schema.sql và seed.sql để ghép điểm theo mã xét tuyển.
USE dut_portal;
SET NAMES utf8mb4;

START TRANSACTION;

INSERT INTO admission_scores (major_id, admission_year, method, score, note)
SELECT m.id, 2026, method_info.method_name,
       CASE WHEN method_info.is_tsa = 1 THEN points.tsa_score ELSE points.thpt_score END,
       method_info.note
FROM majors AS m
JOIN (
    SELECT '7420201' AS major_code, 21.25 AS thpt_score, 14.62 AS tsa_score
    UNION ALL SELECT '7420201A', 22.00, 15.09
    UNION ALL SELECT '7480106', 24.87, 17.30
    UNION ALL SELECT '7480201', 23.00, 15.71
    UNION ALL SELECT '7480201A', 22.00, 15.09
    UNION ALL SELECT '7480201B', 26.38, 18.95
    UNION ALL SELECT '7480201C', 24.63, 17.15
    UNION ALL SELECT '7480201TN', 27.00, NULL
    UNION ALL SELECT '7510105', 20.00, 13.93
    UNION ALL SELECT '7510202', 23.10, 15.84
    UNION ALL SELECT '7510601', 21.50, 14.78
    UNION ALL SELECT '7510701', 22.00, 15.09
    UNION ALL SELECT '7520103A', 23.96, 16.46
    UNION ALL SELECT '7520103B', 23.50, 16.10
    UNION ALL SELECT '7520103C', 21.25, 14.62
    UNION ALL SELECT '7520103E', 20.25, 14.09
    UNION ALL SELECT '7520114', 25.57, 18.09
    UNION ALL SELECT '7520114TN', 25.80, NULL
    UNION ALL SELECT '7520115', 23.23, 15.89
    UNION ALL SELECT '7520115A', 22.35, 15.31
    UNION ALL SELECT '7520118', 21.75, 14.95
    UNION ALL SELECT '7520122', 19.75, 13.78
    UNION ALL SELECT '7520130', 23.96, 16.46
    UNION ALL SELECT '7520130TN', 24.44, NULL
    UNION ALL SELECT 'PFIEV', 20.50, 14.19
    UNION ALL SELECT '7520201', 24.24, 16.74
    UNION ALL SELECT '7520201TN', 25.17, NULL
    UNION ALL SELECT '7520207', 24.68, 17.17
    UNION ALL SELECT '7520207A', 26.62, 19.21
    UNION ALL SELECT '7520207TN', 26.03, NULL
    UNION ALL SELECT '7520207VM', 23.00, 15.71
    UNION ALL SELECT '7520215', 23.50, 16.10
    UNION ALL SELECT '7520216', 26.40, 18.97
    UNION ALL SELECT '7520216TN', 27.10, NULL
    UNION ALL SELECT '7520301', 24.40, 16.89
    UNION ALL SELECT '7520320', 18.25, 13.04
    UNION ALL SELECT '7540101', 20.85, 14.41
    UNION ALL SELECT '7580101', 19.85, 13.83
    UNION ALL SELECT '7580201', 20.35, 14.13
    UNION ALL SELECT '7580201A', 20.00, 13.93
    UNION ALL SELECT '7580201B', 21.10, 14.54
    UNION ALL SELECT '7580201C', 22.25, 15.24
    UNION ALL SELECT '7580201TN', 23.72, NULL
    UNION ALL SELECT '7580202', 18.35, 13.09
    UNION ALL SELECT '7580205', 18.85, 13.31
    UNION ALL SELECT '7580205A', 19.50, 13.65
    UNION ALL SELECT '7580210', 19.50, 13.65
    UNION ALL SELECT '7580301', 20.60, 14.28
    UNION ALL SELECT '7850101', 18.50, 13.15
) AS points ON points.major_code = m.code
CROSS JOIN (
    SELECT 0 AS is_tsa, 'Xét điểm thi THPT' AS method_name,
           'Thang 30. Đại học Đà Nẵng công bố ngày 09/08/2026.' AS note
    UNION ALL
    SELECT 1, 'Đánh giá tư duy (ĐHBK Hà Nội)',
           'Điểm thi Đánh giá tư duy được quy về thang 30 theo công bố của DUT.'
) AS method_info
WHERE method_info.is_tsa = 0 OR points.tsa_score IS NOT NULL
ON DUPLICATE KEY UPDATE score = VALUES(score), note = VALUES(note);

COMMIT;
