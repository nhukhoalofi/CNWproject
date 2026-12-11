-- MySQL 8.0.16 trở lên hoặc MariaDB 10.4 trở lên.
CREATE DATABASE IF NOT EXISTS dut_portal
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE dut_portal;

CREATE TABLE IF NOT EXISTS departments (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    CONSTRAINT uq_departments_name UNIQUE (name)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS majors (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    code           VARCHAR(20) NOT NULL,
    name           VARCHAR(150) NOT NULL,
    department_id  INT NOT NULL,
    summary        VARCHAR(500) NOT NULL,
    curriculum     TEXT NOT NULL,
    knowledge      TEXT NOT NULL,
    career         TEXT NOT NULL,
    featured       BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT uq_majors_code UNIQUE (code),
    CONSTRAINT fk_majors_department FOREIGN KEY (department_id)
        REFERENCES departments(id) ON DELETE RESTRICT,
    INDEX ix_majors_department (department_id),
    INDEX ix_majors_featured (featured)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS curriculum_programs (
    program_code      VARCHAR(12) PRIMARY KEY,
    major_id          INT NOT NULL,
    cohort            SMALLINT UNSIGNED NOT NULL,
    program_name      VARCHAR(200) NOT NULL,
    language          VARCHAR(90) NOT NULL,
    semester_count    TINYINT UNSIGNED NOT NULL,
    total_credits     DECIMAL(5,1) NOT NULL,
    required_credits  DECIMAL(5,1),
    elective_credits  DECIMAL(5,1),
    source_title      VARCHAR(160) NOT NULL DEFAULT 'Hệ thống thông tin sinh viên DUT',
    CONSTRAINT fk_curriculum_program_major FOREIGN KEY (major_id)
        REFERENCES majors(id) ON DELETE CASCADE,
    INDEX ix_curriculum_major_cohort (major_id, cohort)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS admission_scores (
    major_id       INT NOT NULL,
    admission_year SMALLINT UNSIGNED NOT NULL,
    method         VARCHAR(100) NOT NULL,
    score          DECIMAL(5,2) NOT NULL,
    note           VARCHAR(400) NOT NULL DEFAULT '',
    PRIMARY KEY (major_id, admission_year, method),
    CONSTRAINT fk_admission_score_major FOREIGN KEY (major_id)
        REFERENCES majors(id) ON DELETE CASCADE,
    CONSTRAINT chk_admission_score CHECK (score BETWEEN 0 AND 30)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS curriculum_courses (
    program_code  VARCHAR(12) NOT NULL,
    position      SMALLINT UNSIGNED NOT NULL,
    semester      TINYINT UNSIGNED NOT NULL,
    course_code   VARCHAR(30) NOT NULL,
    course_name   VARCHAR(220) NOT NULL,
    credits       DECIMAL(5,1) NOT NULL,
    elective      BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (program_code, position),
    CONSTRAINT fk_curriculum_course_program FOREIGN KEY (program_code)
        REFERENCES curriculum_programs(program_code) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS accounts (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    email           VARCHAR(254) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    full_name       VARCHAR(100) NOT NULL,
    password_hash   VARCHAR(128) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    account_role    VARCHAR(5) CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT 'USER',
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_accounts_email UNIQUE (email),
    CONSTRAINT chk_accounts_role CHECK (account_role IN ('USER', 'ADMIN'))
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS saved_majors (
    account_id INT NOT NULL,
    major_id   INT NOT NULL,
    saved_at   TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    PRIMARY KEY (account_id, major_id),
    CONSTRAINT fk_saved_account FOREIGN KEY (account_id) REFERENCES accounts(id) ON DELETE CASCADE,
    CONSTRAINT fk_saved_major FOREIGN KEY (major_id) REFERENCES majors(id) ON DELETE CASCADE,
    INDEX ix_saved_major (major_id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
