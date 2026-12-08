CREATE DATABASE IF NOT EXISTS pengugarage
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE pengugarage;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS chi_tiet_hoa_don;
DROP TABLE IF EXISTS hoa_don;
DROP TABLE IF EXISTS phieu_phan_cong;
DROP TABLE IF EXISTS chi_tiet_dung_phu_tung;
DROP TABLE IF EXISTS chi_tiet_bao_gia;
DROP TABLE IF EXISTS phieu_bao_gia;
DROP TABLE IF EXISTS phieu_tiep_nhan;
DROP TABLE IF EXISTS phuong_tien;
DROP TABLE IF EXISTS san_pham;
DROP TABLE IF EXISTS danh_muc_san_pham;
DROP TABLE IF EXISTS dich_vu;
DROP TABLE IF EXISTS ma_khuyen_mai;
DROP TABLE IF EXISTS tai_khoan;
DROP TABLE IF EXISTS nhan_vien;
DROP TABLE IF EXISTS khach_hang;
DROP TABLE IF EXISTS hang_xe;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE hang_xe (
    ma_hang_xe VARCHAR(10) NOT NULL,
    ten_hang VARCHAR(100) NOT NULL,
    quoc_gia VARCHAR(100) NOT NULL,
    PRIMARY KEY (ma_hang_xe)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE khach_hang (
    ma_khach_hang VARCHAR(15) NOT NULL,
    ho_ten VARCHAR(150) NOT NULL,
    so_dien_thoai VARCHAR(20) NOT NULL,
    dia_chi VARCHAR(255) DEFAULT NULL,
    gioi_tinh VARCHAR(10) DEFAULT NULL,
    PRIMARY KEY (ma_khach_hang),
    UNIQUE KEY uq_khach_hang_sdt (so_dien_thoai)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE phuong_tien (
    ma_phuong_tien VARCHAR(30) NOT NULL,
    bien_so_xe VARCHAR(20) NOT NULL,
    mau_xe VARCHAR(100) NOT NULL,
    mau_sac_xe VARCHAR(50) NOT NULL,
    nam_san_xuat INT NOT NULL,
    nhien_lieu VARCHAR(20) NOT NULL,
    ma_hang_xe VARCHAR(10) NOT NULL,
    ma_khach_hang VARCHAR(15) NOT NULL,
    PRIMARY KEY (ma_phuong_tien),
    UNIQUE KEY uq_phuong_tien_bien_so (bien_so_xe),
    CONSTRAINT fk_pt_hang_xe FOREIGN KEY (ma_hang_xe) REFERENCES hang_xe (ma_hang_xe) ON UPDATE CASCADE,
    CONSTRAINT fk_pt_khach_hang FOREIGN KEY (ma_khach_hang) REFERENCES khach_hang (ma_khach_hang) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE nhan_vien (
    ma_nhan_vien VARCHAR(10) NOT NULL,
    ho_ten VARCHAR(150) NOT NULL,
    so_dien_thoai VARCHAR(20) NOT NULL,
    dia_chi VARCHAR(255) DEFAULT NULL,
    chuc_vu VARCHAR(30) NOT NULL CHECK (chuc_vu IN ('QUAN_LY','LE_TAN','KY_THUAT_VIEN')),
    trang_thai TINYINT(1) NOT NULL DEFAULT 1,
    chuyen_mon VARCHAR(50) DEFAULT NULL,
    PRIMARY KEY (ma_nhan_vien),
    UNIQUE KEY uq_nhan_vien_sdt (so_dien_thoai)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE tai_khoan (
    ten_dang_nhap VARCHAR(10) NOT NULL,
    mat_khau_ma_hoa VARCHAR(255) NOT NULL,
    trang_thai TINYINT(1) NOT NULL DEFAULT 1,
    ma_nhan_vien VARCHAR(10) NOT NULL,
    PRIMARY KEY (ten_dang_nhap),
    UNIQUE KEY uq_tai_khoan_nv (ma_nhan_vien),
    CONSTRAINT fk_tk_nhan_vien FOREIGN KEY (ma_nhan_vien) REFERENCES nhan_vien (ma_nhan_vien) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE danh_muc_san_pham (
    ma_danh_muc VARCHAR(10) NOT NULL,
    ten_danh_muc VARCHAR(150) NOT NULL,
    mo_ta TEXT DEFAULT NULL,
    trang_thai TINYINT(1) NOT NULL DEFAULT 1,
    PRIMARY KEY (ma_danh_muc)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE san_pham (
    ma_san_pham VARCHAR(20) NOT NULL,
    ten_san_pham VARCHAR(200) NOT NULL,
    don_vi_tinh VARCHAR(50) NOT NULL,
    so_luong_ton INT NOT NULL DEFAULT 0,
    so_luong_ton_toi_thieu INT NOT NULL DEFAULT 0,
    gia_nhap DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    don_gia_ban DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    thue_vat DECIMAL(5,2) NOT NULL DEFAULT 10.00,
    trang_thai TINYINT(1) NOT NULL DEFAULT 1,
    anh_san_pham VARCHAR(500) DEFAULT NULL,
    ma_danh_muc VARCHAR(10) NOT NULL,
    PRIMARY KEY (ma_san_pham),
    CONSTRAINT fk_sp_danh_muc FOREIGN KEY (ma_danh_muc) REFERENCES danh_muc_san_pham (ma_danh_muc) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE dich_vu (
    ma_dich_vu VARCHAR(10) NOT NULL,
    ten_dich_vu VARCHAR(200) NOT NULL,
    mo_ta TEXT DEFAULT NULL,
    don_gia DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    thue_vat DECIMAL(5,2) NOT NULL DEFAULT 10.00,
    co_phu_tung TINYINT(1) NOT NULL DEFAULT 0,
    chuyen_mon VARCHAR(50) DEFAULT NULL,
    trang_thai TINYINT(1) NOT NULL DEFAULT 1,
    PRIMARY KEY (ma_dich_vu)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE ma_khuyen_mai (
    ma_khuyen_mai VARCHAR(50) NOT NULL,
    loai_giam VARCHAR(20) NOT NULL,
    gia_tri_giam DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    gia_tri_toi_thieu_ap_dung DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    ngay_bat_dau_ap_dung DATETIME NOT NULL,
    ngay_het_han DATETIME NOT NULL,
    so_luong_ton INT DEFAULT NULL,
    trang_thai TINYINT(1) NOT NULL DEFAULT 1,
    PRIMARY KEY (ma_khuyen_mai)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE phieu_tiep_nhan (
    ma_tiep_nhan VARCHAR(50) NOT NULL,
    thoi_gian_tiep_nhan DATETIME NOT NULL,
    trang_thai VARCHAR(30) NOT NULL,
    so_km_hien_tai DOUBLE NOT NULL DEFAULT 0,
    yeu_cau_khach_hang TEXT NOT NULL,
    tinh_trang_noi_that TEXT DEFAULT NULL,
    tinh_trang_ngoai_that TEXT DEFAULT NULL,
    so_chia_khoa INT NOT NULL DEFAULT 1,
    ghi_chu TEXT DEFAULT NULL,
    ma_phuong_tien VARCHAR(30) NOT NULL,
    ma_nhan_vien VARCHAR(10) NOT NULL,
    PRIMARY KEY (ma_tiep_nhan),
    CONSTRAINT fk_ptn_phuong_tien FOREIGN KEY (ma_phuong_tien) REFERENCES phuong_tien (ma_phuong_tien) ON UPDATE CASCADE,
    CONSTRAINT fk_ptn_nhan_vien FOREIGN KEY (ma_nhan_vien) REFERENCES nhan_vien (ma_nhan_vien) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE phieu_bao_gia (
    ma_bao_gia VARCHAR(60) NOT NULL,
    thoi_gian_lap DATETIME NOT NULL,
    trang_thai VARCHAR(30) NOT NULL,
    ly_do_tu_choi TEXT DEFAULT NULL,
    ghi_chu TEXT DEFAULT NULL,
    ma_tiep_nhan VARCHAR(50) NOT NULL,
    ma_nhan_vien VARCHAR(10) NOT NULL,
    PRIMARY KEY (ma_bao_gia),
    CONSTRAINT fk_pbg_tiep_nhan FOREIGN KEY (ma_tiep_nhan) REFERENCES phieu_tiep_nhan (ma_tiep_nhan) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_pbg_nhan_vien FOREIGN KEY (ma_nhan_vien) REFERENCES nhan_vien (ma_nhan_vien) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE chi_tiet_bao_gia (
    ma_bao_gia VARCHAR(60) NOT NULL,
    ma_dich_vu VARCHAR(10) NOT NULL,
    don_gia_dich_vu DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    duoc_chap_nhan TINYINT(1) NOT NULL DEFAULT 0,
    ghi_chu TEXT DEFAULT NULL,
    PRIMARY KEY (ma_bao_gia, ma_dich_vu),
    CONSTRAINT fk_ctbg_bao_gia FOREIGN KEY (ma_bao_gia) REFERENCES phieu_bao_gia (ma_bao_gia) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ctbg_dich_vu FOREIGN KEY (ma_dich_vu) REFERENCES dich_vu (ma_dich_vu) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE chi_tiet_dung_phu_tung (
    ma_bao_gia VARCHAR(60) NOT NULL,
    ma_dich_vu VARCHAR(10) NOT NULL,
    ma_san_pham VARCHAR(20) NOT NULL,
    so_luong INT NOT NULL DEFAULT 1,
    don_gia DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    da_tru_kho TINYINT(1) NOT NULL DEFAULT 0,
    ghi_chu TEXT DEFAULT NULL,
    PRIMARY KEY (ma_bao_gia, ma_dich_vu, ma_san_pham),
    CONSTRAINT fk_ctdpt_ctbg FOREIGN KEY (ma_bao_gia, ma_dich_vu) REFERENCES chi_tiet_bao_gia (ma_bao_gia, ma_dich_vu) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ctdpt_san_pham FOREIGN KEY (ma_san_pham) REFERENCES san_pham (ma_san_pham) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE phieu_phan_cong (
    ma_phan_cong VARCHAR(70) NOT NULL,
    thoi_gian_phan_cong DATETIME NOT NULL,
    thoi_gian_bat_dau DATETIME DEFAULT NULL,
    thoi_gian_hoan_thanh DATETIME DEFAULT NULL,
    trang_thai_sua VARCHAR(30) NOT NULL,
    ghi_chu TEXT DEFAULT NULL,
    ma_nhan_vien VARCHAR(10) NOT NULL,
    ma_bao_gia VARCHAR(60) NOT NULL,
    ma_dich_vu VARCHAR(10) NOT NULL,
    PRIMARY KEY (ma_phan_cong),
    UNIQUE KEY uq_ppc_hang_muc (ma_bao_gia, ma_dich_vu),
    CONSTRAINT fk_ppc_nhan_vien FOREIGN KEY (ma_nhan_vien) REFERENCES nhan_vien (ma_nhan_vien) ON UPDATE CASCADE,
    CONSTRAINT fk_ppc_ctbg FOREIGN KEY (ma_bao_gia, ma_dich_vu) REFERENCES chi_tiet_bao_gia (ma_bao_gia, ma_dich_vu) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE hoa_don (
    ma_hoa_don VARCHAR(50) NOT NULL,
    loai_hoa_don VARCHAR(20) NOT NULL,
    thoi_gian_lap DATETIME NOT NULL,
    trang_thai_thanh_toan VARCHAR(30) NOT NULL,
    phuong_thuc_thanh_toan VARCHAR(30) DEFAULT NULL,
    thoi_gian_thanh_toan DATETIME DEFAULT NULL,
    ghi_chu TEXT DEFAULT NULL,
    ma_khach_hang VARCHAR(15) NOT NULL,
    ma_nhan_vien VARCHAR(10) NOT NULL,
    ma_khuyen_mai VARCHAR(50) DEFAULT NULL,
    ma_tiep_nhan VARCHAR(50) DEFAULT NULL,
    PRIMARY KEY (ma_hoa_don),
    CONSTRAINT fk_hd_khach_hang FOREIGN KEY (ma_khach_hang) REFERENCES khach_hang (ma_khach_hang) ON UPDATE CASCADE,
    CONSTRAINT fk_hd_nhan_vien FOREIGN KEY (ma_nhan_vien) REFERENCES nhan_vien (ma_nhan_vien) ON UPDATE CASCADE,
    CONSTRAINT fk_hd_khuyen_mai FOREIGN KEY (ma_khuyen_mai) REFERENCES ma_khuyen_mai (ma_khuyen_mai) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_hd_tiep_nhan FOREIGN KEY (ma_tiep_nhan) REFERENCES phieu_tiep_nhan (ma_tiep_nhan) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE chi_tiet_hoa_don (
    ma_hoa_don VARCHAR(50) NOT NULL,
    loai_hang_muc VARCHAR(20) NOT NULL,
    ma_dich_vu VARCHAR(10) DEFAULT NULL,
    ma_san_pham VARCHAR(20) DEFAULT NULL,
    so_luong INT NOT NULL DEFAULT 1,
    don_gia DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    UNIQUE KEY uq_cthd_dv (ma_hoa_don, ma_dich_vu),
    UNIQUE KEY uq_cthd_sp (ma_hoa_don, ma_san_pham),
    CONSTRAINT fk_cthd_hoa_don FOREIGN KEY (ma_hoa_don) REFERENCES hoa_don (ma_hoa_don) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_cthd_dich_vu FOREIGN KEY (ma_dich_vu) REFERENCES dich_vu (ma_dich_vu) ON UPDATE CASCADE,
    CONSTRAINT fk_cthd_san_pham FOREIGN KEY (ma_san_pham) REFERENCES san_pham (ma_san_pham) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE ROLE IF NOT EXISTS 'role_quan_ly','role_le_tan','role_ky_thuat_vien';
-- 3. QUAN_LY ---------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.chi_tiet_bao_gia       TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.chi_tiet_dung_phu_tung TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE         ON pengugarage.chi_tiet_hoa_don       TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.danh_muc_san_pham      TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.dich_vu                TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.hang_xe                TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE         ON pengugarage.hoa_don                TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.khach_hang             TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.ma_khuyen_mai          TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.nhan_vien              TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.phieu_bao_gia          TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.phieu_phan_cong        TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.phieu_tiep_nhan        TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.phuong_tien            TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.san_pham               TO 'role_quan_ly';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.tai_khoan              TO 'role_quan_ly';

-- 4. LE_TAN ----------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE         ON pengugarage.chi_tiet_bao_gia       TO 'role_le_tan';
GRANT SELECT                         ON pengugarage.chi_tiet_dung_phu_tung TO 'role_le_tan';
GRANT SELECT, INSERT, UPDATE         ON pengugarage.chi_tiet_hoa_don       TO 'role_le_tan';
GRANT SELECT                         ON pengugarage.danh_muc_san_pham      TO 'role_le_tan';
GRANT SELECT                         ON pengugarage.dich_vu                TO 'role_le_tan';
GRANT SELECT                         ON pengugarage.hang_xe                TO 'role_le_tan';
GRANT SELECT, INSERT, UPDATE         ON pengugarage.hoa_don                TO 'role_le_tan';
GRANT SELECT, INSERT, UPDATE         ON pengugarage.khach_hang             TO 'role_le_tan';
GRANT SELECT                         ON pengugarage.ma_khuyen_mai          TO 'role_le_tan';
GRANT SELECT                         ON pengugarage.nhan_vien              TO 'role_le_tan';  -- chon KTV khi phan cong
GRANT SELECT, INSERT, UPDATE         ON pengugarage.phieu_bao_gia          TO 'role_le_tan';
GRANT SELECT, INSERT, UPDATE         ON pengugarage.phieu_phan_cong        TO 'role_le_tan';
GRANT SELECT, INSERT, UPDATE         ON pengugarage.phieu_tiep_nhan        TO 'role_le_tan';
GRANT SELECT, INSERT, UPDATE, DELETE ON pengugarage.phuong_tien            TO 'role_le_tan';  -- UC020
GRANT SELECT                         ON pengugarage.san_pham               TO 'role_le_tan';
GRANT UPDATE (so_luong_ton)          ON pengugarage.san_pham               TO 'role_le_tan';  -- chi duoc tru ton kho khi ban
-- tai_khoan: khong cap quyen

-- 5. KY_THUAT_VIEN ---------------------------------------------------------
GRANT SELECT, INSERT, UPDATE         ON pengugarage.chi_tiet_bao_gia       TO 'role_ky_thuat_vien'; -- UC044
GRANT SELECT, INSERT, UPDATE         ON pengugarage.chi_tiet_dung_phu_tung TO 'role_ky_thuat_vien';
GRANT SELECT                         ON pengugarage.danh_muc_san_pham      TO 'role_ky_thuat_vien';
GRANT SELECT                         ON pengugarage.dich_vu                TO 'role_ky_thuat_vien';
GRANT SELECT                         ON pengugarage.hang_xe                TO 'role_ky_thuat_vien';
GRANT SELECT                         ON pengugarage.khach_hang             TO 'role_ky_thuat_vien';
GRANT SELECT                         ON pengugarage.nhan_vien              TO 'role_ky_thuat_vien';
GRANT SELECT                         ON pengugarage.phieu_bao_gia          TO 'role_ky_thuat_vien';
GRANT SELECT                         ON pengugarage.phieu_phan_cong        TO 'role_ky_thuat_vien';
GRANT UPDATE (thoi_gian_bat_dau, thoi_gian_hoan_thanh, trang_thai_sua, ghi_chu)
                                     ON pengugarage.phieu_phan_cong        TO 'role_ky_thuat_vien'; -- UC043, UC045
GRANT SELECT                         ON pengugarage.phieu_tiep_nhan        TO 'role_ky_thuat_vien';
GRANT UPDATE (trang_thai, ghi_chu)   ON pengugarage.phieu_tiep_nhan        TO 'role_ky_thuat_vien';
GRANT SELECT                         ON pengugarage.phuong_tien            TO 'role_ky_thuat_vien';
GRANT UPDATE (mau_sac_xe, nhien_lieu, nam_san_xuat)
                                     ON pengugarage.phuong_tien            TO 'role_ky_thuat_vien'; -- UC047
GRANT SELECT, INSERT, UPDATE         ON pengugarage.san_pham               TO 'role_ky_thuat_vien'; -- UC024-027
-- hoa_don, chi_tiet_hoa_don, ma_khuyen_mai, tai_khoan: khong cap quyen

DROP PROCEDURE IF EXISTS sp_tu_cap_quyen;
DELIMITER $$
CREATE PROCEDURE sp_tu_cap_quyen(IN p_mat_khau_tam VARCHAR(100))
BEGIN
  DECLARE done   TINYINT DEFAULT 0;
  DECLARE v_user VARCHAR(10);
  DECLARE v_role VARCHAR(30);

  DECLARE cur CURSOR FOR
    SELECT tk.ten_dang_nhap,
           CASE nv.chuc_vu WHEN 'QUAN_LY'       THEN 'role_quan_ly'
                           WHEN 'LE_TAN'        THEN 'role_le_tan'
                           WHEN 'KY_THUAT_VIEN' THEN 'role_ky_thuat_vien' END
    FROM tai_khoan tk
    JOIN nhan_vien nv ON nv.ma_nhan_vien = tk.ma_nhan_vien
    WHERE tk.trang_thai = 1
      AND nv.chuc_vu IN ('QUAN_LY','LE_TAN','KY_THUAT_VIEN')
      AND NOT EXISTS (SELECT 1 FROM mysql.user u WHERE BINARY u.User = BINARY tk.ten_dang_nhap);
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

  OPEN cur;
  lap: LOOP
    FETCH cur INTO v_user, v_role;
    IF done = 1 THEN LEAVE lap; END IF;

    SET @sql = CONCAT('CREATE USER ', QUOTE(v_user), '@''%'' IDENTIFIED BY ',
                      QUOTE(p_mat_khau_tam));
    PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;

    SET @sql = CONCAT('GRANT ', v_role, ' TO ', QUOTE(v_user), '@''%''');
    PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;
    SET @sql = CONCAT('SET DEFAULT ROLE ', v_role, ' FOR ', QUOTE(v_user), '@''%''');
    PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;
  END LOOP;
  CLOSE cur;
END$$
DELIMITER ;


SET GLOBAL event_scheduler = ON;
DROP EVENT IF EXISTS ev_tu_cap_quyen;
CREATE EVENT ev_tu_cap_quyen
  ON SCHEDULE EVERY 10 SECOND
  DO CALL sp_tu_cap_quyen('123456');   -- doi mat khau tam o day

-- Khởi tạo sẵn 3 nhân viên & 3 tài khoản mẫu tương ứng 3 vai trò (Mật khẩu gốc đăng nhập: 123456)
-- Chuỗi băm SHA-256 của '123456': 8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92
INSERT INTO nhan_vien (ma_nhan_vien, ho_ten, so_dien_thoai, dia_chi, chuc_vu, trang_thai, chuyen_mon) VALUES
    ('NV000', 'Nguyễn Thành Nam', '0901000000', 'Quận 1, TP. Hồ Chí Minh', 'QUAN_LY', 1, NULL),
    ('NV001', 'Trần Thị Thu Hà', '0901000001', 'Quận Gò Vấp, TP. Hồ Chí Minh', 'LE_TAN', 1, NULL),
    ('NV002', 'Lê Hoàng Phúc', '0901000002', 'TP. Thủ Đức, TP. Hồ Chí Minh', 'KY_THUAT_VIEN', 1, 'CHUYEN_BAO_DUONG'),
    ('NV003', 'Trần Quốc Bảo', '0901000003', 'Quận Bình Thạnh, TP. Hồ Chí Minh', 'KY_THUAT_VIEN', 1, 'CHUYEN_SUA_HE_THONG_DIEN'),
    ('NV004', 'Lê Hoàng Nam', '0901000004', 'Quận 7, TP. Hồ Chí Minh', 'KY_THUAT_VIEN', 1, 'CHUYEN_THAY_THE_LINH_KIEN'),
    ('NV005', 'Nguyễn Văn Toàn', '0901000005', 'Quận Tân Bình, TP. Hồ Chí Minh', 'KY_THUAT_VIEN', 1, 'CHUYEN_CHAM_SOC_VE_SINH_RUA_XE'),
    ('NV006', 'Hoàng Văn Khang', '0901000006', 'Quận 12, TP. Hồ Chí Minh', 'KY_THUAT_VIEN', 1, 'CHUYEN_BAO_DUONG'),
    ('NV007', 'Vũ Đình Trọng', '0901000007', 'Quận Tân Phú, TP. Hồ Chí Minh', 'KY_THUAT_VIEN', 1, 'CHUYEN_SUA_HE_THONG_DIEN'),
    ('NV008', 'Đặng Quốc Hùng', '0901000008', 'Quận 8, TP. Hồ Chí Minh', 'KY_THUAT_VIEN', 1, 'CHUYEN_THAY_THE_LINH_KIEN'),
    ('NV009', 'Bùi Minh Trí', '0901000009', 'Quận Phú Nhuận, TP. Hồ Chí Minh', 'KY_THUAT_VIEN', 1, 'CHUYEN_CHAM_SOC_VE_SINH_RUA_XE'),
    ('NV010', 'Phạm Thu Trang', '0901000010', 'Quận 3, TP. Hồ Chí Minh', 'LE_TAN', 1, NULL);

INSERT INTO tai_khoan (ten_dang_nhap, mat_khau_ma_hoa, trang_thai, ma_nhan_vien) VALUES
    ('NV000', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 1, 'NV000'),
    ('NV001', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 1, 'NV001'),
    ('NV002', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 1, 'NV002'),
    ('NV003', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 1, 'NV003'),
    ('NV004', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 1, 'NV004'),
    ('NV005', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 1, 'NV005'),
    ('NV006', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 1, 'NV006'),
    ('NV007', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 1, 'NV007'),
    ('NV008', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 1, 'NV008'),
    ('NV009', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 1, 'NV009'),
    ('NV010', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 1, 'NV010');

-- =====================================================================
-- DỮ LIỆU MẪU HỆ THỐNG (01/11/2026 - 08/12/2026)
-- =====================================================================

-- 1. Danh mục Hãng Xe (Mã theo chuẩn HX(?!000)\d{3})
INSERT INTO `hang_xe` (`ma_hang_xe`, `ten_hang`, `quoc_gia`) VALUES
('HX001', 'Toyota', 'Nhật Bản'),
('HX002', 'Honda', 'Nhật Bản'),
('HX003', 'Hyundai', 'Hàn Quốc'),
('HX004', 'Ford', 'Mỹ'),
('HX005', 'Kia', 'Hàn Quốc'),
('HX006', 'Mazda', 'Nhật Bản'),
('HX007', 'Mitsubishi', 'Nhật Bản'),
('HX008', 'VinFast', 'Việt Nam');

-- 2. Danh mục Khách Hàng (5 khách cũ + 2 khách mới tháng 11 + 2 khách mới tháng 12)
INSERT INTO `khach_hang` (`ma_khach_hang`, `ho_ten`, `so_dien_thoai`, `dia_chi`, `gioi_tinh`) VALUES
('KH000000000', 'Khách vãng lai', '0000000000', 'Tại xưởng', 'Khác'),
('KH000000001', 'Nguyễn Văn An', '0912345678', '123 Nguyễn Văn Cừ, Quận 5, TP.HCM', 'Nam'),
('KH000000002', 'Trần Thị Mai', '0987654321', '456 Lê Văn Sỹ, Quận 3, TP.HCM', 'Nữ'),
('KH000000003', 'Lê Hoàng Long', '0909123456', '789 Quang Trung, Gò Vấp, TP.HCM', 'Nam'),
('KH000000004', 'Phạm Minh Tuấn', '0938111222', '12 Đại lộ Bình Dương, Thủ Dầu Một', 'Nam'),
('KH000000005', 'Đỗ Quỳnh Trang', '0977888999', '34 Đồng Khởi, Biên Hòa, Đồng Nai', 'Nữ'),
('KH000000006', 'Võ Tấn Phát', '0918222333', '88 Xa lộ Hà Nội, TP. Thủ Đức, TP.HCM', 'Nam'),
('KH000000007', 'Ngô Bảo Ngọc', '0903444555', '215 Nguyễn Thị Minh Khai, Quận 1, TP.HCM', 'Nữ'),
('KH000000008', 'Bùi Đức Thắng', '0934666777', '45 Cộng Hòa, Tân Bình, TP.HCM', 'Nam'),
('KH000000009', 'Huỳnh Thảo Vy', '0989888111', '102 Phan Xích Long, Phú Nhuận, TP.HCM', 'Nữ');

-- 3. Danh mục Phương Tiện
INSERT INTO `phuong_tien` (`ma_phuong_tien`, `bien_so_xe`, `mau_xe`, `mau_sac_xe`, `nam_san_xuat`, `nhien_lieu`, `ma_hang_xe`, `ma_khach_hang`) VALUES
('PT-KH000000001-001', '51F-123.45', 'Vios E CVT', 'Trắng', 2021, 'XANG', 'HX001', 'KH000000001'),
('PT-KH000000002-001', '51G-678.90', 'City RS', 'Đỏ', 2022, 'XANG', 'HX002', 'KH000000002'),
('PT-KH000000003-001', '60A-456.78', 'Accent 1.4 AT', 'Đen', 2020, 'XANG', 'HX003', 'KH000000003'),
('PT-KH000000004-001', '61K-890.12', 'VF8 Plus', 'Xanh', 2023, 'DIEN', 'HX008', 'KH000000004'),
('PT-KH000000005-001', '43B-345.67', 'Ranger XLS', 'Bạc', 2019, 'DAU', 'HX004', 'KH000000005'),
('PT-KH000000006-001', '51H-234.56', 'Mazda 3 Luxury', 'Xám', 2022, 'XANG', 'HX006', 'KH000000006'),
('PT-KH000000007-001', '51K-567.89', 'Seltos Premium', 'Trắng', 2023, 'XANG', 'HX005', 'KH000000007'),
('PT-KH000000008-001', '51L-345.12', 'Xpander Cross', 'Đen', 2024, 'XANG', 'HX007', 'KH000000008'),
('PT-KH000000009-001', '51M-789.01', 'Corolla Cross', 'Bạc', 2023, 'HYBRID', 'HX001', 'KH000000009');

-- 4. Danh Mục Sản Phẩm (Mã DMxxx từ DM001 đến DM007)
INSERT INTO `danh_muc_san_pham` (`ma_danh_muc`, `ten_danh_muc`, `mo_ta`, `trang_thai`) VALUES
('DM001', 'Phụ tùng động cơ', 'Bao gồm lọc dầu, lọc gió động cơ, bugi đánh lửa', 1),
('DM002', 'Phụ tùng phanh & gầm', 'Bao gồm má phanh, giảm xóc, rotuyn lái', 1),
('DM003', 'Dầu nhớt & dung dịch', 'Bao gồm dầu động cơ, nước làm mát, dầu phanh', 1),
('DM004', 'Điện & ắc quy', 'Bao gồm bình ắc quy, bóng đèn chiếu sáng, cầu chì & relay', 1),
('DM005', 'Lốp & phụ tùng bánh xe', 'Bao gồm lốp ô tô, van lốp, vật tư vá lốp', 1),
('DM006', 'Chăm sóc & vật tư gara', 'Bao gồm dung dịch vệ sinh, vật tư sửa chữa, gạt mưa', 1),
('DM007', 'Phụ tùng khác & Đồ chơi xe', 'Các phụ kiện và phụ tùng bổ trợ khác', 1);

-- 5. Danh mục Sản Phẩm (54 sản phẩm, có 3 sản phẩm tồn kho thấp để cảnh báo)
INSERT INTO `san_pham` (`ma_san_pham`, `ten_san_pham`, `don_vi_tinh`, `so_luong_ton`, `so_luong_ton_toi_thieu`, `gia_nhap`, `don_gia_ban`, `thue_vat`, `trang_thai`, `anh_san_pham`, `ma_danh_muc`) VALUES
('SP-DM001-001', 'Lọc dầu Toyota Vios', 'Cái', 20, 5, 80000.00, 110000.00, 10.00, 1, 'img/products/AnhSanPham_DM01_SP001.jpg', 'DM001'),
('SP-DM001-002', 'Lọc dầu Honda City', 'Cái', 15, 5, 90000.00, 125000.00, 10.00, 1, 'img/products/AnhSanPham_DM01_SP002.jpg', 'DM001'),
('SP-DM001-003', 'Lọc dầu Hyundai Accent', 'Cái', 18, 5, 85000.00, 120000.00, 10.00, 1, 'img/products/AnhSanPham_DM01_SP003.jpg', 'DM001'),
('SP-DM001-004', 'Lọc gió Toyota Vios', 'Cái', 15, 4, 100000.00, 140000.00, 10.00, 1, 'img/products/AnhSanPham_DM01_SP004.jpg', 'DM001'),
('SP-DM001-005', 'Lọc gió Honda City', 'Cái', 12, 4, 110000.00, 150000.00, 10.00, 1, 'img/products/AnhSanPham_DM01_SP005.jpg', 'DM001'),
('SP-DM001-006', 'Lọc gió Hyundai Accent', 'Cái', 16, 4, 95000.00, 135000.00, 10.00, 1, 'img/products/AnhSanPham_DM01_SP006.jpg', 'DM001'),
('SP-DM001-007', 'Bugi NGK tiêu chuẩn', 'Cái', 30, 8, 70000.00, 100000.00, 10.00, 1, 'img/products/AnhSanPham_DM01_SP007.jpg', 'DM001'),
('SP-DM001-008', 'Bugi Denso tiêu chuẩn', 'Cái', 25, 8, 75000.00, 105000.00, 10.00, 1, 'img/products/AnhSanPham_DM01_SP008.jpg', 'DM001'),
('SP-DM001-009', 'Bugi Iridium NGK', 'Cái', 2, 3, 180000.00, 240000.00, 10.00, 1, 'img/products/AnhSanPham_DM01_SP009.jpg', 'DM001'),
('SP-DM002-001', 'Má phanh trước Toyota Vios', 'Bộ', 8, 3, 450000.00, 600000.00, 10.00, 1, 'img/products/AnhSanPham_DM02_SP001.jpg', 'DM002'),
('SP-DM002-002', 'Má phanh trước Honda City', 'Bộ', 6, 2, 500000.00, 680000.00, 10.00, 1, 'img/products/AnhSanPham_DM02_SP002.jpg', 'DM002'),
('SP-DM002-003', 'Má phanh trước Hyundai Accent', 'Bộ', 7, 3, 420000.00, 570000.00, 10.00, 1, 'img/products/AnhSanPham_DM02_SP003.jpg', 'DM002'),
('SP-DM002-004', 'Giảm xóc trước Toyota Vios', 'Cái', 4, 2, 850000.00, 1100000.00, 10.00, 1, 'img/products/AnhSanPham_DM02_SP004.jpg', 'DM002'),
('SP-DM002-005', 'Giảm xóc sau Honda City', 'Cái', 4, 2, 750000.00, 980000.00, 10.00, 1, 'img/products/AnhSanPham_DM02_SP005.jpg', 'DM002'),
('SP-DM002-006', 'Giảm xóc trước Hyundai Accent', 'Cái', 1, 2, 800000.00, 1050000.00, 10.00, 1, 'img/products/AnhSanPham_DM02_SP006.jpg', 'DM002'),
('SP-DM002-007', 'Rotuyn lái Toyota Vios', 'Cái', 8, 3, 180000.00, 250000.00, 10.00, 1, 'img/products/AnhSanPham_DM02_SP007.jpg', 'DM002'),
('SP-DM002-008', 'Rotuyn lái Honda City', 'Cái', 6, 2, 200000.00, 280000.00, 10.00, 1, 'img/products/AnhSanPham_DM02_SP008.jpg', 'DM002'),
('SP-DM002-009', 'Rotuyn lái Hyundai Accent', 'Cái', 7, 3, 190000.00, 260000.00, 10.00, 1, 'img/products/AnhSanPham_DM02_SP009.jpg', 'DM002'),
('SP-DM003-001', 'Castrol Magnatec 5W-30 1L', 'Chai', 24, 6, 160000.00, 210000.00, 10.00, 1, 'img/products/AnhSanPham_DM03_SP001.jpg', 'DM003'),
('SP-DM003-002', 'Mobil Super 3000 5W-30 1L', 'Chai', 20, 5, 180000.00, 235000.00, 10.00, 1, 'img/products/AnhSanPham_DM03_SP002.jpg', 'DM003'),
('SP-DM003-003', 'Shell Helix HX8 5W-40 1L', 'Chai', 18, 5, 190000.00, 250000.00, 10.00, 1, 'img/products/AnhSanPham_DM03_SP003.jpg', 'DM003'),
('SP-DM003-004', 'Nước làm mát xanh 1L', 'Chai', 20, 5, 70000.00, 100000.00, 10.00, 1, 'img/products/AnhSanPham_DM03_SP004.jpg', 'DM003'),
('SP-DM003-005', 'Nước làm mát đỏ 1L', 'Chai', 18, 5, 80000.00, 115000.00, 10.00, 1, 'img/products/AnhSanPham_DM03_SP005.jpg', 'DM003'),
('SP-DM003-006', 'Nước làm mát đậm đặc 1L', 'Chai', 10, 3, 120000.00, 165000.00, 10.00, 1, 'img/products/AnhSanPham_DM03_SP006.jpg', 'DM003'),
('SP-DM003-007', 'Dầu phanh DOT3 500ml', 'Chai', 20, 5, 70000.00, 100000.00, 10.00, 1, 'img/products/AnhSanPham_DM03_SP007.jpg', 'DM003'),
('SP-DM003-008', 'Dầu phanh DOT4 500ml', 'Chai', 18, 5, 90000.00, 125000.00, 10.00, 1, 'img/products/AnhSanPham_DM03_SP008.jpg', 'DM003'),
('SP-DM003-009', 'Dầu phanh DOT4 1L', 'Chai', 10, 3, 160000.00, 220000.00, 10.00, 1, 'img/products/AnhSanPham_DM03_SP009.jpg', 'DM003'),
('SP-DM004-001', 'Ắc quy GS 12V 45Ah', 'Bình', 5, 2, 950000.00, 1200000.00, 10.00, 1, 'img/products/AnhSanPham_DM04_SP001.jpg', 'DM004'),
('SP-DM004-002', 'Ắc quy GS 12V 60Ah', 'Bình', 4, 2, 1250000.00, 1550000.00, 10.00, 1, 'img/products/AnhSanPham_DM04_SP002.jpg', 'DM004'),
('SP-DM004-003', 'Ắc quy Đồng Nai 12V 45Ah', 'Bình', 5, 2, 850000.00, 1080000.00, 10.00, 1, 'img/products/AnhSanPham_DM04_SP003.jpg', 'DM004'),
('SP-DM004-004', 'Bóng halogen H4 12V', 'Cái', 15, 4, 70000.00, 100000.00, 10.00, 1, 'img/products/AnhSanPham_DM04_SP004.jpg', 'DM004'),
('SP-DM004-005', 'Bóng halogen H7 12V', 'Cái', 12, 4, 75000.00, 110000.00, 10.00, 1, 'img/products/AnhSanPham_DM04_SP005.jpg', 'DM004'),
('SP-DM004-006', 'Bóng LED H4', 'Cái', 6, 2, 350000.00, 480000.00, 10.00, 1, 'img/products/AnhSanPham_DM04_SP006.jpg', 'DM004'),
('SP-DM004-007', 'Cầu chì 15A', 'Cái', 50, 10, 5000.00, 10000.00, 10.00, 1, 'img/products/AnhSanPham_DM04_SP007.jpg', 'DM004'),
('SP-DM004-008', 'Cầu chì 20A', 'Cái', 50, 10, 5000.00, 10000.00, 10.00, 1, 'img/products/AnhSanPham_DM04_SP008.jpg', 'DM004'),
('SP-DM004-009', 'Relay 12V', 'Cái', 10, 3, 50000.00, 80000.00, 10.00, 1, 'img/products/AnhSanPham_DM04_SP009.jpg', 'DM004'),
('SP-DM005-001', 'Michelin 205/55R16', 'Cái', 4, 2, 1650000.00, 1950000.00, 10.00, 1, 'img/products/AnhSanPham_DM05_SP001.jpg', 'DM005'),
('SP-DM005-002', 'Bridgestone 205/55R16', 'Cái', 4, 2, 1450000.00, 1750000.00, 10.00, 1, 'img/products/AnhSanPham_DM05_SP002.jpg', 'DM005'),
('SP-DM005-003', 'Michelin 215/60R17', 'Cái', 1, 1, 2200000.00, 2600000.00, 10.00, 1, 'img/products/AnhSanPham_DM05_SP003.jpg', 'DM005'),
('SP-DM005-004', 'Van lốp cao su', 'Cái', 30, 8, 10000.00, 20000.00, 10.00, 1, 'img/products/AnhSanPham_DM05_SP004.jpg', 'DM005'),
('SP-DM005-005', 'Van lốp kim loại', 'Cái', 15, 4, 25000.00, 45000.00, 10.00, 1, 'img/products/AnhSanPham_DM05_SP005.jpg', 'DM005'),
('SP-DM005-006', 'Nắp van lốp', 'Cái', 20, 5, 10000.00, 20000.00, 10.00, 1, 'img/products/AnhSanPham_DM05_SP006.jpg', 'DM005'),
('SP-DM005-007', 'Miếng vá lốp không săm', 'Miếng', 50, 10, 5000.00, 10000.00, 10.00, 1, 'img/products/AnhSanPham_DM05_SP007.jpg', 'DM005'),
('SP-DM005-008', 'Keo vá lốp', 'Chai', 10, 3, 40000.00, 60000.00, 10.00, 1, 'img/products/AnhSanPham_DM05_SP008.jpg', 'DM005'),
('SP-DM005-009', 'Bộ vá lốp không săm', 'Bộ', 5, 2, 80000.00, 120000.00, 10.00, 1, 'img/products/AnhSanPham_DM05_SP009.jpg', 'DM005'),
('SP-DM006-001', 'Dung dịch vệ sinh nội thất 500ml', 'Chai', 10, 3, 80000.00, 120000.00, 10.00, 1, 'img/products/AnhSanPham_DM06_SP001.jpg', 'DM006'),
('SP-DM006-002', 'Dung dịch vệ sinh kính 500ml', 'Chai', 12, 3, 45000.00, 70000.00, 10.00, 1, 'img/products/AnhSanPham_DM06_SP002.jpg', 'DM006'),
('SP-DM006-003', 'Dung dịch vệ sinh mâm xe 500ml', 'Chai', 8, 2, 90000.00, 130000.00, 10.00, 1, 'img/products/AnhSanPham_DM06_SP003.jpg', 'DM006'),
('SP-DM006-004', 'Keo làm kín gioăng', 'Tuýp', 10, 3, 60000.00, 90000.00, 10.00, 1, 'img/products/AnhSanPham_DM06_SP004.jpg', 'DM006'),
('SP-DM006-005', 'Băng keo điện', 'Cuộn', 20, 5, 10000.00, 20000.00, 10.00, 1, 'img/products/AnhSanPham_DM06_SP005.jpg', 'DM006'),
('SP-DM006-006', 'Dây rút nhựa 200mm', 'Bịch', 15, 4, 15000.00, 25000.00, 10.00, 1, 'img/products/AnhSanPham_DM06_SP006.jpg', 'DM006'),
('SP-DM006-007', 'Gạt mưa 24 inch', 'Cái', 10, 3, 100000.00, 145000.00, 10.00, 1, 'img/products/AnhSanPham_DM06_SP007.jpg', 'DM006'),
('SP-DM006-008', 'Gạt mưa 18 inch', 'Cái', 10, 3, 85000.00, 125000.00, 10.00, 1, 'img/products/AnhSanPham_DM06_SP008.jpg', 'DM006'),
('SP-DM006-009', 'Bộ gạt mưa trước', 'Bộ', 8, 2, 180000.00, 250000.00, 10.00, 1, 'img/products/AnhSanPham_DM06_SP009.jpg', 'DM006');

-- 6. Danh mục Dịch Vụ Kỹ Thuật (19 dịch vụ chuẩn DV\d{3})
INSERT INTO `dich_vu` (`ma_dich_vu`, `ten_dich_vu`, `mo_ta`, `don_gia`, `thue_vat`, `co_phu_tung`, `chuyen_mon`, `trang_thai`) VALUES
('DV000', 'Kiểm tra & chẩn đoán tổng quát', 'Khảo sát tình trạng xe, quét lỗi động cơ/hộp số, chẩn đoán hư hỏng gầm máy', 0.00, 10.00, 1, 'CHUYEN_BAO_DUONG', 1),
('DV001', 'Thay dầu động cơ', 'Nhóm: Bảo dưỡng. Vật tư: Dầu nhớt & dung dịch. Áp dụng: Dầu động cơ', 80000.00, 10.00, 1, 'CHUYEN_BAO_DUONG', 1),
('DV002', 'Thay lọc dầu động cơ', 'Nhóm: Bảo dưỡng. Vật tư: Phụ tùng động cơ. Áp dụng: Lọc dầu', 50000.00, 10.00, 1, 'CHUYEN_BAO_DUONG', 1),
('DV003', 'Thay lọc gió động cơ', 'Nhóm: Bảo dưỡng. Vật tư: Phụ tùng động cơ. Áp dụng: Lọc gió động cơ', 40000.00, 10.00, 1, 'CHUYEN_BAO_DUONG', 1),
('DV004', 'Thay bugi', 'Nhóm: Bảo dưỡng. Vật tư: Phụ tùng động cơ. Áp dụng: Bugi', 60000.00, 10.00, 1, 'CHUYEN_BAO_DUONG', 1),
('DV005', 'Bảo dưỡng định kỳ tổng quát', 'Nhóm: Bảo dưỡng. Vật tư: Phụ tùng động cơ; Dầu nhớt & dung dịch', 350000.00, 10.00, 1, 'CHUYEN_BAO_DUONG', 1),
('DV006', 'Thay má phanh', 'Nhóm: Hệ thống phanh. Vật tư: Phụ tùng phanh & gầm', 150000.00, 10.00, 1, 'CHUYEN_THAY_THE_LINH_KIEN', 1),
('DV007', 'Thay dầu phanh', 'Nhóm: Hệ thống phanh. Vật tư: Dầu nhớt & dung dịch', 100000.00, 10.00, 1, 'CHUYEN_THAY_THE_LINH_KIEN', 1),
('DV008', 'Thay giảm xóc', 'Nhóm: Hệ thống gầm. Vật tư: Phụ tùng phanh & gầm', 250000.00, 10.00, 1, 'CHUYEN_THAY_THE_LINH_KIEN', 1),
('DV009', 'Thay rotuyn lái', 'Nhóm: Hệ thống lái. Vật tư: Phụ tùng phanh & gầm', 180000.00, 10.00, 1, 'CHUYEN_THAY_THE_LINH_KIEN', 1),
('DV010', 'Bổ sung/thay nước làm mát', 'Nhóm: Hệ thống làm mát. Vật tư: Dầu nhớt & dung dịch', 70000.00, 10.00, 1, 'CHUYEN_BAO_DUONG', 1),
('DV011', 'Thay ắc quy', 'Nhóm: Hệ thống điện. Vật tư: Điện & ắc quy', 50000.00, 10.00, 1, 'CHUYEN_SUA_HE_THONG_DIEN', 1),
('DV012', 'Thay bóng đèn', 'Nhóm: Hệ thống điện. Vật tư: Điện & ắc quy', 40000.00, 10.00, 1, 'CHUYEN_SUA_HE_THONG_DIEN', 1),
('DV013', 'Kiểm tra/thay cầu chì, relay', 'Nhóm: Hệ thống điện. Vật tư: Điện & ắc quy', 50000.00, 10.00, 1, 'CHUYEN_SUA_HE_THONG_DIEN', 1),
('DV014', 'Thay lốp ô tô', 'Nhóm: Lốp xe. Vật tư: Lốp & phụ tùng bánh xe', 80000.00, 10.00, 1, 'CHUYEN_THAY_THE_LINH_KIEN', 1),
('DV015', 'Vá lốp không săm', 'Nhóm: Lốp xe. Thuần công vá lốp, không dùng phụ tùng thay mới', 40000.00, 10.00, 0, 'CHUYEN_THAY_THE_LINH_KIEN', 1),
('DV016', 'Thay van lốp', 'Nhóm: Lốp xe. Vật tư: Lốp & phụ tùng bánh xe', 30000.00, 10.00, 1, 'CHUYEN_THAY_THE_LINH_KIEN', 1),
('DV017', 'Vệ sinh nội thất, kính, mâm xe', 'Nhóm: Chăm sóc xe. Thuần công chăm sóc vệ sinh xưởng', 200000.00, 10.00, 0, 'CHUYEN_CHAM_SOC_VE_SINH_RUA_XE', 1),
('DV018', 'Thay gạt mưa', 'Nhóm: Hệ thống gạt mưa. Vật tư: Chăm sóc & vật tư gara', 30000.00, 10.00, 1, 'CHUYEN_THAY_THE_LINH_KIEN', 1);

-- 7. Danh mục Mã Khuyến Mãi
INSERT INTO `ma_khuyen_mai` (`ma_khuyen_mai`, `loai_giam`, `gia_tri_giam`, `gia_tri_toi_thieu_ap_dung`, `ngay_bat_dau_ap_dung`, `ngay_het_han`, `so_luong_ton`, `trang_thai`) VALUES
('KM_CHAOMUNG', 'PHAN_TRAM', 10.00, 200000.00, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 200, 1),
('KM_TRIAN', 'SO_TIEN', 50000.00, 300000.00, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 150, 1),
('KM_HE2026', 'PHAN_TRAM', 15.00, 500000.00, '2026-05-01 00:00:00', '2026-08-31 23:59:59', 80, 1),
('KM_DAUNHOT', 'SO_TIEN', 30000.00, 200000.00, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 300, 1);

-- 8. Phiếu Tiếp Nhận Mẫu (49 phiếu rải đều 01/11/2026 - 08/12/2026)
INSERT INTO `phieu_tiep_nhan` (`ma_tiep_nhan`, `thoi_gian_tiep_nhan`, `trang_thai`, `so_km_hien_tai`, `yeu_cau_khach_hang`, `tinh_trang_noi_that`, `tinh_trang_ngoai_that`, `so_chia_khoa`, `ghi_chu`, `ma_phuong_tien`, `ma_nhan_vien`) VALUES
('TN-PT-KH000000001-001-011126-01', '2026-11-01 08:15:00', 'THANH_TOAN', 15000.00, 'Thay dầu động cơ định kỳ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000001-001', 'NV001'),
('TN-PT-KH000000004-001-021126-01', '2026-11-02 08:15:00', 'THANH_TOAN', 20950.00, 'Xe đề yếu, kiểm tra thay bình ắc quy', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000004-001', 'NV010'),
('TN-PT-KH000000007-001-031126-01', '2026-11-03 08:15:00', 'THANH_TOAN', 26900.00, 'Thay bóng đèn pha bị mờ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000007-001', 'NV001'),
('TN-PT-KH000000003-001-041126-01', '2026-11-04 08:15:00', 'THANH_TOAN', 32850.00, 'Kiểm tra và thay lọc dầu động cơ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000003-001', 'NV010'),
('TN-PT-KH000000006-001-051126-01', '2026-11-05 08:15:00', 'THANH_TOAN', 38800.00, 'Vệ sinh nội thất, tẩy ố kính & mâm xe', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000006-001', 'NV001'),
('TN-PT-KH000000002-001-061126-01', '2026-11-06 08:15:00', 'DA_HUY', 44750.00, 'Thay cần gạt mưa trước bị rít', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000002-001', 'NV010'),
('TN-PT-KH000000005-001-071126-01', '2026-11-07 08:15:00', 'THANH_TOAN', 50700.00, 'Phanh kêu, cần kiểm tra thay má phanh', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000005-001', 'NV001'),
('TN-PT-KH000000001-001-081126-01', '2026-11-08 08:15:00', 'THANH_TOAN', 18400.00, 'Kiểm tra két nước và bổ sung nước làm mát', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000001-001', 'NV010'),
('TN-PT-KH000000004-001-091126-01', '2026-11-09 08:15:00', 'THANH_TOAN', 24350.00, 'Thay dầu động cơ định kỳ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000004-001', 'NV001'),
('TN-PT-KH000000007-001-101126-01', '2026-11-10 08:15:00', 'THANH_TOAN', 30300.00, 'Xe đề yếu, kiểm tra thay bình ắc quy', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000007-001', 'NV010'),
('TN-PT-KH000000003-001-111126-01', '2026-11-11 08:15:00', 'THANH_TOAN', 36250.00, 'Thay bóng đèn pha bị mờ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000003-001', 'NV001'),
('TN-PT-KH000000006-001-121126-01', '2026-11-12 08:15:00', 'THANH_TOAN', 42200.00, 'Kiểm tra và thay lọc dầu động cơ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000006-001', 'NV010'),
('TN-PT-KH000000002-001-131126-01', '2026-11-13 08:15:00', 'THANH_TOAN', 48150.00, 'Vệ sinh nội thất, tẩy ố kính & mâm xe', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000002-001', 'NV001'),
('TN-PT-KH000000005-001-141126-01', '2026-11-14 08:15:00', 'THANH_TOAN', 15850.00, 'Thay cần gạt mưa trước bị rít', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000005-001', 'NV010'),
('TN-PT-KH000000001-001-151126-01', '2026-11-15 08:15:00', 'THANH_TOAN', 21800.00, 'Phanh kêu, cần kiểm tra thay má phanh', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000001-001', 'NV001'),
('TN-PT-KH000000004-001-161126-01', '2026-11-16 08:15:00', 'THANH_TOAN', 27750.00, 'Kiểm tra két nước và bổ sung nước làm mát', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000004-001', 'NV010'),
('TN-PT-KH000000007-001-171126-01', '2026-11-17 08:15:00', 'THANH_TOAN', 33700.00, 'Thay dầu động cơ định kỳ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000007-001', 'NV001'),
('TN-PT-KH000000003-001-181126-01', '2026-11-18 08:15:00', 'THANH_TOAN', 39650.00, 'Xe đề yếu, kiểm tra thay bình ắc quy', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000003-001', 'NV010'),
('TN-PT-KH000000006-001-191126-01', '2026-11-19 08:15:00', 'DA_HUY', 45600.00, 'Thay bóng đèn pha bị mờ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000006-001', 'NV001'),
('TN-PT-KH000000002-001-201126-01', '2026-11-20 08:15:00', 'THANH_TOAN', 51550.00, 'Kiểm tra và thay lọc dầu động cơ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000002-001', 'NV010'),
('TN-PT-KH000000005-001-211126-01', '2026-11-21 08:15:00', 'THANH_TOAN', 19250.00, 'Vệ sinh nội thất, tẩy ố kính & mâm xe', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000005-001', 'NV001'),
('TN-PT-KH000000001-001-221126-01', '2026-11-22 08:15:00', 'THANH_TOAN', 25200.00, 'Thay cần gạt mưa trước bị rít', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000001-001', 'NV010'),
('TN-PT-KH000000004-001-231126-01', '2026-11-23 08:15:00', 'THANH_TOAN', 31150.00, 'Phanh kêu, cần kiểm tra thay má phanh', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000004-001', 'NV001'),
('TN-PT-KH000000007-001-241126-01', '2026-11-24 08:15:00', 'THANH_TOAN', 37100.00, 'Kiểm tra két nước và bổ sung nước làm mát', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000007-001', 'NV010'),
('TN-PT-KH000000003-001-251126-01', '2026-11-25 08:15:00', 'THANH_TOAN', 43050.00, 'Thay dầu động cơ định kỳ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000003-001', 'NV001'),
('TN-PT-KH000000006-001-261126-01', '2026-11-26 08:15:00', 'THANH_TOAN', 49000.00, 'Xe đề yếu, kiểm tra thay bình ắc quy', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000006-001', 'NV010'),
('TN-PT-KH000000002-001-271126-01', '2026-11-27 08:15:00', 'THANH_TOAN', 16700.00, 'Thay bóng đèn pha bị mờ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000002-001', 'NV001'),
('TN-PT-KH000000005-001-281126-01', '2026-11-28 08:15:00', 'THANH_TOAN', 22650.00, 'Kiểm tra và thay lọc dầu động cơ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000005-001', 'NV010'),
('TN-PT-KH000000001-001-291126-01', '2026-11-29 08:15:00', 'THANH_TOAN', 28600.00, 'Vệ sinh nội thất, tẩy ố kính & mâm xe', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000001-001', 'NV001'),
('TN-PT-KH000000004-001-301126-01', '2026-11-30 08:15:00', 'THANH_TOAN', 34550.00, 'Thay cần gạt mưa trước bị rít', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000004-001', 'NV010'),
('TN-PT-KH000000001-001-011226-01', '2026-12-01 08:15:00', 'THANH_TOAN', 40500.00, 'Phanh kêu, cần kiểm tra thay má phanh', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000001-001', 'NV001'),
('TN-PT-KH000000002-001-011226-02', '2026-12-01 10:15:00', 'THANH_TOAN', 43050.00, 'Xe đề yếu, kiểm tra thay bình ắc quy', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 2, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000002-001', 'NV010'),
('TN-PT-KH000000004-001-021226-01', '2026-12-02 08:15:00', 'THANH_TOAN', 46450.00, 'Kiểm tra két nước và bổ sung nước làm mát', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000004-001', 'NV010'),
('TN-PT-KH000000005-001-021226-02', '2026-12-02 10:15:00', 'THANH_TOAN', 49000.00, 'Thay bóng đèn pha bị mờ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 2, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000005-001', 'NV001'),
('TN-PT-KH000000007-001-031226-01', '2026-12-03 08:15:00', 'THANH_TOAN', 52400.00, 'Thay dầu động cơ định kỳ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000007-001', 'NV001'),
('TN-PT-KH000000008-001-031226-02', '2026-12-03 10:15:00', 'THANH_TOAN', 16700.00, 'Kiểm tra và thay lọc dầu động cơ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 2, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000008-001', 'NV010'),
('TN-PT-KH000000001-001-041226-01', '2026-12-04 08:15:00', 'DA_HUY', 20100.00, 'Xe đề yếu, kiểm tra thay bình ắc quy', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000001-001', 'NV010'),
('TN-PT-KH000000002-001-041226-02', '2026-12-04 10:15:00', 'THANH_TOAN', 22650.00, 'Vệ sinh nội thất, tẩy ố kính & mâm xe', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 2, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000002-001', 'NV001'),
('TN-PT-KH000000004-001-051226-01', '2026-12-05 08:15:00', 'THANH_TOAN', 26050.00, 'Thay bóng đèn pha bị mờ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000004-001', 'NV001'),
('TN-PT-KH000000005-001-051226-02', '2026-12-05 10:15:00', 'THANH_TOAN', 28600.00, 'Thay cần gạt mưa trước bị rít', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 2, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000005-001', 'NV010'),
('TN-PT-KH000000007-001-061226-01', '2026-12-06 08:15:00', 'THANH_TOAN', 32000.00, 'Kiểm tra và thay lọc dầu động cơ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000007-001', 'NV010'),
('TN-PT-KH000000008-001-061226-02', '2026-12-06 10:15:00', 'THANH_TOAN', 34550.00, 'Phanh kêu, cần kiểm tra thay má phanh', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 2, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000008-001', 'NV001'),
('TN-PT-KH000000001-001-071226-01', '2026-12-07 08:15:00', 'THANH_TOAN', 37950.00, 'Vệ sinh nội thất, tẩy ố kính & mâm xe', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000001-001', 'NV001'),
('TN-PT-KH000000002-001-071226-02', '2026-12-07 10:15:00', 'THANH_TOAN', 40500.00, 'Kiểm tra két nước và bổ sung nước làm mát', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 2, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000002-001', 'NV010'),
('TN-PT-KH000000004-001-081226-01', '2026-12-08 08:15:00', 'THANH_TOAN', 43900.00, 'Thay cần gạt mưa trước bị rít', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000004-001', 'NV010'),
('TN-PT-KH000000005-001-081226-02', '2026-12-08 10:15:00', 'THANH_TOAN', 46450.00, 'Thay dầu động cơ định kỳ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 2, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000005-001', 'NV001'),
('TN-PT-KH000000006-001-081226-03', '2026-12-08 12:15:00', 'THANH_TOAN', 49000.00, 'Kiểm tra và thay lọc dầu động cơ', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV006 - Hoàng Văn Khang] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000006-001', 'NV010'),
('TN-PT-KH000000007-001-081226-04', '2026-12-08 14:15:00', 'THANH_TOAN', 51550.00, 'Phanh kêu, cần kiểm tra thay má phanh', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 2, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000007-001', 'NV001'),
('TN-PT-KH000000008-001-081226-05', '2026-12-08 16:15:00', 'THANH_TOAN', 15850.00, 'Xe đề yếu, kiểm tra thay bình ắc quy', 'Nội thất bình thường', 'Ngoại thất nguyên vẹn', 1, '[KTV kiểm tra: NV002 - Lê Hoàng Phúc] Tiếp nhận kiểm tra & xử lý theo yêu cầu khách.', 'PT-KH000000008-001', 'NV010');

-- 9. Phiếu Báo Giá Mẫu (KTV chuyên bảo dưỡng NV002/NV006)
INSERT INTO `phieu_bao_gia` (`ma_bao_gia`, `thoi_gian_lap`, `trang_thai`, `ly_do_tu_choi`, `ghi_chu`, `ma_tiep_nhan`, `ma_nhan_vien`) VALUES
('BG-TN-PT-KH000000001-001-011126-01-001', '2026-11-01 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000001-001-011126-01', 'NV002'),
('BG-TN-PT-KH000000004-001-021126-01-001', '2026-11-02 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000004-001-021126-01', 'NV006'),
('BG-TN-PT-KH000000007-001-031126-01-001', '2026-11-03 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000007-001-031126-01', 'NV002'),
('BG-TN-PT-KH000000003-001-041126-01-001', '2026-11-04 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000003-001-041126-01', 'NV006'),
('BG-TN-PT-KH000000006-001-051126-01-001', '2026-11-05 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000006-001-051126-01', 'NV002'),
('BG-TN-PT-KH000000002-001-061126-01-001', '2026-11-06 08:35:00', 'TU_CHOI', 'Khách hẹn quay lại dịp khác do cần chờ ngân sách', 'KTV chuyên bảo dưỡng đã kiểm tra, khách từ chối báo giá', 'TN-PT-KH000000002-001-061126-01', 'NV006'),
('BG-TN-PT-KH000000005-001-071126-01-001', '2026-11-07 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000005-001-071126-01', 'NV002'),
('BG-TN-PT-KH000000001-001-081126-01-001', '2026-11-08 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000001-001-081126-01', 'NV006'),
('BG-TN-PT-KH000000004-001-091126-01-001', '2026-11-09 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000004-001-091126-01', 'NV002'),
('BG-TN-PT-KH000000007-001-101126-01-001', '2026-11-10 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000007-001-101126-01', 'NV006'),
('BG-TN-PT-KH000000003-001-111126-01-001', '2026-11-11 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000003-001-111126-01', 'NV002'),
('BG-TN-PT-KH000000006-001-121126-01-001', '2026-11-12 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000006-001-121126-01', 'NV006'),
('BG-TN-PT-KH000000002-001-131126-01-001', '2026-11-13 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000002-001-131126-01', 'NV002'),
('BG-TN-PT-KH000000005-001-141126-01-001', '2026-11-14 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000005-001-141126-01', 'NV006'),
('BG-TN-PT-KH000000001-001-151126-01-001', '2026-11-15 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000001-001-151126-01', 'NV002'),
('BG-TN-PT-KH000000004-001-161126-01-001', '2026-11-16 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000004-001-161126-01', 'NV006'),
('BG-TN-PT-KH000000007-001-171126-01-001', '2026-11-17 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000007-001-171126-01', 'NV002'),
('BG-TN-PT-KH000000003-001-181126-01-001', '2026-11-18 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000003-001-181126-01', 'NV006'),
('BG-TN-PT-KH000000006-001-191126-01-001', '2026-11-19 08:35:00', 'TU_CHOI', 'Khách hẹn quay lại dịp khác do cần chờ ngân sách', 'KTV chuyên bảo dưỡng đã kiểm tra, khách từ chối báo giá', 'TN-PT-KH000000006-001-191126-01', 'NV002'),
('BG-TN-PT-KH000000002-001-201126-01-001', '2026-11-20 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000002-001-201126-01', 'NV006'),
('BG-TN-PT-KH000000005-001-211126-01-001', '2026-11-21 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000005-001-211126-01', 'NV002'),
('BG-TN-PT-KH000000001-001-221126-01-001', '2026-11-22 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000001-001-221126-01', 'NV006'),
('BG-TN-PT-KH000000004-001-231126-01-001', '2026-11-23 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000004-001-231126-01', 'NV002'),
('BG-TN-PT-KH000000007-001-241126-01-001', '2026-11-24 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000007-001-241126-01', 'NV006'),
('BG-TN-PT-KH000000003-001-251126-01-001', '2026-11-25 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000003-001-251126-01', 'NV002'),
('BG-TN-PT-KH000000006-001-261126-01-001', '2026-11-26 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000006-001-261126-01', 'NV006'),
('BG-TN-PT-KH000000002-001-271126-01-001', '2026-11-27 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000002-001-271126-01', 'NV002'),
('BG-TN-PT-KH000000005-001-281126-01-001', '2026-11-28 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000005-001-281126-01', 'NV006'),
('BG-TN-PT-KH000000001-001-291126-01-001', '2026-11-29 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000001-001-291126-01', 'NV002'),
('BG-TN-PT-KH000000004-001-301126-01-001', '2026-11-30 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000004-001-301126-01', 'NV006'),
('BG-TN-PT-KH000000001-001-011226-01-001', '2026-12-01 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000001-001-011226-01', 'NV002'),
('BG-TN-PT-KH000000002-001-011226-02-001', '2026-12-01 10:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000002-001-011226-02', 'NV006'),
('BG-TN-PT-KH000000004-001-021226-01-001', '2026-12-02 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000004-001-021226-01', 'NV006'),
('BG-TN-PT-KH000000005-001-021226-02-001', '2026-12-02 10:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000005-001-021226-02', 'NV002'),
('BG-TN-PT-KH000000007-001-031226-01-001', '2026-12-03 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000007-001-031226-01', 'NV002'),
('BG-TN-PT-KH000000008-001-031226-02-001', '2026-12-03 10:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000008-001-031226-02', 'NV006'),
('BG-TN-PT-KH000000001-001-041226-01-001', '2026-12-04 08:35:00', 'TU_CHOI', 'Khách hẹn quay lại dịp khác do cần chờ ngân sách', 'KTV chuyên bảo dưỡng đã kiểm tra, khách từ chối báo giá', 'TN-PT-KH000000001-001-041226-01', 'NV006'),
('BG-TN-PT-KH000000002-001-041226-02-001', '2026-12-04 10:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000002-001-041226-02', 'NV002'),
('BG-TN-PT-KH000000004-001-051226-01-001', '2026-12-05 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000004-001-051226-01', 'NV002'),
('BG-TN-PT-KH000000005-001-051226-02-001', '2026-12-05 10:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000005-001-051226-02', 'NV006'),
('BG-TN-PT-KH000000007-001-061226-01-001', '2026-12-06 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000007-001-061226-01', 'NV006'),
('BG-TN-PT-KH000000008-001-061226-02-001', '2026-12-06 10:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000008-001-061226-02', 'NV002'),
('BG-TN-PT-KH000000001-001-071226-01-001', '2026-12-07 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000001-001-071226-01', 'NV002'),
('BG-TN-PT-KH000000002-001-071226-02-001', '2026-12-07 10:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000002-001-071226-02', 'NV006'),
('BG-TN-PT-KH000000004-001-081226-01-001', '2026-12-08 08:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000004-001-081226-01', 'NV006'),
('BG-TN-PT-KH000000005-001-081226-02-001', '2026-12-08 10:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000005-001-081226-02', 'NV002'),
('BG-TN-PT-KH000000006-001-081226-03-001', '2026-12-08 12:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000006-001-081226-03', 'NV006'),
('BG-TN-PT-KH000000007-001-081226-04-001', '2026-12-08 14:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000007-001-081226-04', 'NV002'),
('BG-TN-PT-KH000000008-001-081226-05-001', '2026-12-08 16:35:00', 'DA_CHAP_THUAN', NULL, 'Khách hàng đã đồng ý toàn bộ hạng mục báo giá', 'TN-PT-KH000000008-001-081226-05', 'NV002');

-- 10. Chi Tiết Báo Giá Mẫu
INSERT INTO `chi_tiet_bao_gia` (`ma_bao_gia`, `ma_dich_vu`, `don_gia_dich_vu`, `duoc_chap_nhan`, `ghi_chu`) VALUES
('BG-TN-PT-KH000000001-001-011126-01-001', 'DV001', 80000.00, 1, 'Thay dầu động cơ'),
('BG-TN-PT-KH000000004-001-021126-01-001', 'DV011', 50000.00, 1, 'Thay ắc quy'),
('BG-TN-PT-KH000000007-001-031126-01-001', 'DV012', 40000.00, 1, 'Thay bóng đèn'),
('BG-TN-PT-KH000000003-001-041126-01-001', 'DV002', 50000.00, 1, 'Thay lọc dầu động cơ'),
('BG-TN-PT-KH000000006-001-051126-01-001', 'DV017', 200000.00, 1, 'Vệ sinh nội thất, kính, mâm xe'),
('BG-TN-PT-KH000000002-001-061126-01-001', 'DV018', 30000.00, 0, 'Thay gạt mưa'),
('BG-TN-PT-KH000000005-001-071126-01-001', 'DV006', 150000.00, 1, 'Thay má phanh'),
('BG-TN-PT-KH000000001-001-081126-01-001', 'DV010', 70000.00, 1, 'Bổ sung/thay nước làm mát'),
('BG-TN-PT-KH000000004-001-091126-01-001', 'DV001', 80000.00, 1, 'Thay dầu động cơ'),
('BG-TN-PT-KH000000007-001-101126-01-001', 'DV011', 50000.00, 1, 'Thay ắc quy'),
('BG-TN-PT-KH000000003-001-111126-01-001', 'DV012', 40000.00, 1, 'Thay bóng đèn'),
('BG-TN-PT-KH000000006-001-121126-01-001', 'DV002', 50000.00, 1, 'Thay lọc dầu động cơ'),
('BG-TN-PT-KH000000002-001-131126-01-001', 'DV017', 200000.00, 1, 'Vệ sinh nội thất, kính, mâm xe'),
('BG-TN-PT-KH000000005-001-141126-01-001', 'DV018', 30000.00, 1, 'Thay gạt mưa'),
('BG-TN-PT-KH000000001-001-151126-01-001', 'DV006', 150000.00, 1, 'Thay má phanh'),
('BG-TN-PT-KH000000004-001-161126-01-001', 'DV010', 70000.00, 1, 'Bổ sung/thay nước làm mát'),
('BG-TN-PT-KH000000007-001-171126-01-001', 'DV001', 80000.00, 1, 'Thay dầu động cơ'),
('BG-TN-PT-KH000000003-001-181126-01-001', 'DV011', 50000.00, 1, 'Thay ắc quy'),
('BG-TN-PT-KH000000006-001-191126-01-001', 'DV012', 40000.00, 0, 'Thay bóng đèn'),
('BG-TN-PT-KH000000002-001-201126-01-001', 'DV002', 50000.00, 1, 'Thay lọc dầu động cơ'),
('BG-TN-PT-KH000000005-001-211126-01-001', 'DV017', 200000.00, 1, 'Vệ sinh nội thất, kính, mâm xe'),
('BG-TN-PT-KH000000001-001-221126-01-001', 'DV018', 30000.00, 1, 'Thay gạt mưa'),
('BG-TN-PT-KH000000004-001-231126-01-001', 'DV006', 150000.00, 1, 'Thay má phanh'),
('BG-TN-PT-KH000000007-001-241126-01-001', 'DV010', 70000.00, 1, 'Bổ sung/thay nước làm mát'),
('BG-TN-PT-KH000000003-001-251126-01-001', 'DV001', 80000.00, 1, 'Thay dầu động cơ'),
('BG-TN-PT-KH000000006-001-261126-01-001', 'DV011', 50000.00, 1, 'Thay ắc quy'),
('BG-TN-PT-KH000000002-001-271126-01-001', 'DV012', 40000.00, 1, 'Thay bóng đèn'),
('BG-TN-PT-KH000000005-001-281126-01-001', 'DV002', 50000.00, 1, 'Thay lọc dầu động cơ'),
('BG-TN-PT-KH000000001-001-291126-01-001', 'DV017', 200000.00, 1, 'Vệ sinh nội thất, kính, mâm xe'),
('BG-TN-PT-KH000000004-001-301126-01-001', 'DV018', 30000.00, 1, 'Thay gạt mưa'),
('BG-TN-PT-KH000000001-001-011226-01-001', 'DV006', 150000.00, 1, 'Thay má phanh'),
('BG-TN-PT-KH000000002-001-011226-02-001', 'DV011', 50000.00, 1, 'Thay ắc quy'),
('BG-TN-PT-KH000000004-001-021226-01-001', 'DV010', 70000.00, 1, 'Bổ sung/thay nước làm mát'),
('BG-TN-PT-KH000000005-001-021226-02-001', 'DV012', 40000.00, 1, 'Thay bóng đèn'),
('BG-TN-PT-KH000000007-001-031226-01-001', 'DV001', 80000.00, 1, 'Thay dầu động cơ'),
('BG-TN-PT-KH000000008-001-031226-02-001', 'DV002', 50000.00, 1, 'Thay lọc dầu động cơ'),
('BG-TN-PT-KH000000001-001-041226-01-001', 'DV011', 50000.00, 0, 'Thay ắc quy'),
('BG-TN-PT-KH000000002-001-041226-02-001', 'DV017', 200000.00, 1, 'Vệ sinh nội thất, kính, mâm xe'),
('BG-TN-PT-KH000000004-001-051226-01-001', 'DV012', 40000.00, 1, 'Thay bóng đèn'),
('BG-TN-PT-KH000000005-001-051226-02-001', 'DV018', 30000.00, 1, 'Thay gạt mưa'),
('BG-TN-PT-KH000000007-001-061226-01-001', 'DV002', 50000.00, 1, 'Thay lọc dầu động cơ'),
('BG-TN-PT-KH000000008-001-061226-02-001', 'DV006', 150000.00, 1, 'Thay má phanh'),
('BG-TN-PT-KH000000001-001-071226-01-001', 'DV017', 200000.00, 1, 'Vệ sinh nội thất, kính, mâm xe'),
('BG-TN-PT-KH000000002-001-071226-02-001', 'DV010', 70000.00, 1, 'Bổ sung/thay nước làm mát'),
('BG-TN-PT-KH000000004-001-081226-01-001', 'DV018', 30000.00, 1, 'Thay gạt mưa'),
('BG-TN-PT-KH000000005-001-081226-02-001', 'DV001', 80000.00, 1, 'Thay dầu động cơ'),
('BG-TN-PT-KH000000006-001-081226-03-001', 'DV002', 50000.00, 1, 'Thay lọc dầu động cơ'),
('BG-TN-PT-KH000000007-001-081226-04-001', 'DV006', 150000.00, 1, 'Thay má phanh'),
('BG-TN-PT-KH000000008-001-081226-05-001', 'DV000', 0.00, 1, 'Kiểm tra & chẩn đoán tổng quát'),
('BG-TN-PT-KH000000008-001-081226-05-001', 'DV011', 50000.00, 1, 'Thay ắc quy');

-- 11. Chi Tiết Dùng Phụ Tùng
INSERT INTO `chi_tiet_dung_phu_tung` (`ma_bao_gia`, `ma_dich_vu`, `ma_san_pham`, `so_luong`, `don_gia`, `da_tru_kho`, `ghi_chu`) VALUES
('BG-TN-PT-KH000000001-001-011126-01-001', 'DV001', 'SP-DM003-001', 4, 210000.00, 1, '4 chai Castrol Magnatec 5W-30 1L'),
('BG-TN-PT-KH000000004-001-021126-01-001', 'DV011', 'SP-DM004-002', 1, 1550000.00, 1, '1 bình Ắc quy GS 12V 60Ah'),
('BG-TN-PT-KH000000007-001-031126-01-001', 'DV012', 'SP-DM004-006', 1, 480000.00, 1, '1 bóng LED H4'),
('BG-TN-PT-KH000000003-001-041126-01-001', 'DV002', 'SP-DM001-001', 1, 110000.00, 1, '1 lọc dầu Toyota Vios'),
('BG-TN-PT-KH000000002-001-061126-01-001', 'DV018', 'SP-DM006-009', 1, 250000.00, 0, '1 bộ gạt mưa trước'),
('BG-TN-PT-KH000000005-001-071126-01-001', 'DV006', 'SP-DM002-002', 1, 680000.00, 1, '1 bộ má phanh trước Honda City'),
('BG-TN-PT-KH000000001-001-081126-01-001', 'DV010', 'SP-DM003-004', 2, 100000.00, 1, '2 chai Nước làm mát xanh 1L'),
('BG-TN-PT-KH000000004-001-091126-01-001', 'DV001', 'SP-DM003-001', 4, 210000.00, 1, '4 chai Castrol Magnatec 5W-30 1L'),
('BG-TN-PT-KH000000007-001-101126-01-001', 'DV011', 'SP-DM004-002', 1, 1550000.00, 1, '1 bình Ắc quy GS 12V 60Ah'),
('BG-TN-PT-KH000000003-001-111126-01-001', 'DV012', 'SP-DM004-006', 1, 480000.00, 1, '1 bóng LED H4'),
('BG-TN-PT-KH000000006-001-121126-01-001', 'DV002', 'SP-DM001-001', 1, 110000.00, 1, '1 lọc dầu Toyota Vios'),
('BG-TN-PT-KH000000005-001-141126-01-001', 'DV018', 'SP-DM006-009', 1, 250000.00, 1, '1 bộ gạt mưa trước'),
('BG-TN-PT-KH000000001-001-151126-01-001', 'DV006', 'SP-DM002-002', 1, 680000.00, 1, '1 bộ má phanh trước Honda City'),
('BG-TN-PT-KH000000004-001-161126-01-001', 'DV010', 'SP-DM003-004', 2, 100000.00, 1, '2 chai Nước làm mát xanh 1L'),
('BG-TN-PT-KH000000007-001-171126-01-001', 'DV001', 'SP-DM003-001', 4, 210000.00, 1, '4 chai Castrol Magnatec 5W-30 1L'),
('BG-TN-PT-KH000000003-001-181126-01-001', 'DV011', 'SP-DM004-002', 1, 1550000.00, 1, '1 bình Ắc quy GS 12V 60Ah'),
('BG-TN-PT-KH000000006-001-191126-01-001', 'DV012', 'SP-DM004-006', 1, 480000.00, 0, '1 bóng LED H4'),
('BG-TN-PT-KH000000002-001-201126-01-001', 'DV002', 'SP-DM001-001', 1, 110000.00, 1, '1 lọc dầu Toyota Vios'),
('BG-TN-PT-KH000000001-001-221126-01-001', 'DV018', 'SP-DM006-009', 1, 250000.00, 1, '1 bộ gạt mưa trước'),
('BG-TN-PT-KH000000004-001-231126-01-001', 'DV006', 'SP-DM002-002', 1, 680000.00, 1, '1 bộ má phanh trước Honda City'),
('BG-TN-PT-KH000000007-001-241126-01-001', 'DV010', 'SP-DM003-004', 2, 100000.00, 1, '2 chai Nước làm mát xanh 1L'),
('BG-TN-PT-KH000000003-001-251126-01-001', 'DV001', 'SP-DM003-001', 4, 210000.00, 1, '4 chai Castrol Magnatec 5W-30 1L'),
('BG-TN-PT-KH000000006-001-261126-01-001', 'DV011', 'SP-DM004-002', 1, 1550000.00, 1, '1 bình Ắc quy GS 12V 60Ah'),
('BG-TN-PT-KH000000002-001-271126-01-001', 'DV012', 'SP-DM004-006', 1, 480000.00, 1, '1 bóng LED H4'),
('BG-TN-PT-KH000000005-001-281126-01-001', 'DV002', 'SP-DM001-001', 1, 110000.00, 1, '1 lọc dầu Toyota Vios'),
('BG-TN-PT-KH000000004-001-301126-01-001', 'DV018', 'SP-DM006-009', 1, 250000.00, 1, '1 bộ gạt mưa trước'),
('BG-TN-PT-KH000000001-001-011226-01-001', 'DV006', 'SP-DM002-002', 1, 680000.00, 1, '1 bộ má phanh trước Honda City'),
('BG-TN-PT-KH000000002-001-011226-02-001', 'DV011', 'SP-DM004-002', 1, 1550000.00, 1, '1 bình Ắc quy GS 12V 60Ah'),
('BG-TN-PT-KH000000004-001-021226-01-001', 'DV010', 'SP-DM003-004', 2, 100000.00, 1, '2 chai Nước làm mát xanh 1L'),
('BG-TN-PT-KH000000005-001-021226-02-001', 'DV012', 'SP-DM004-006', 1, 480000.00, 1, '1 bóng LED H4'),
('BG-TN-PT-KH000000007-001-031226-01-001', 'DV001', 'SP-DM003-001', 4, 210000.00, 1, '4 chai Castrol Magnatec 5W-30 1L'),
('BG-TN-PT-KH000000008-001-031226-02-001', 'DV002', 'SP-DM001-001', 1, 110000.00, 1, '1 lọc dầu Toyota Vios'),
('BG-TN-PT-KH000000001-001-041226-01-001', 'DV011', 'SP-DM004-002', 1, 1550000.00, 0, '1 bình Ắc quy GS 12V 60Ah'),
('BG-TN-PT-KH000000004-001-051226-01-001', 'DV012', 'SP-DM004-006', 1, 480000.00, 1, '1 bóng LED H4'),
('BG-TN-PT-KH000000005-001-051226-02-001', 'DV018', 'SP-DM006-009', 1, 250000.00, 1, '1 bộ gạt mưa trước'),
('BG-TN-PT-KH000000007-001-061226-01-001', 'DV002', 'SP-DM001-001', 1, 110000.00, 1, '1 lọc dầu Toyota Vios'),
('BG-TN-PT-KH000000008-001-061226-02-001', 'DV006', 'SP-DM002-002', 1, 680000.00, 1, '1 bộ má phanh trước Honda City'),
('BG-TN-PT-KH000000002-001-071226-02-001', 'DV010', 'SP-DM003-004', 2, 100000.00, 1, '2 chai Nước làm mát xanh 1L'),
('BG-TN-PT-KH000000004-001-081226-01-001', 'DV018', 'SP-DM006-009', 1, 250000.00, 1, '1 bộ gạt mưa trước'),
('BG-TN-PT-KH000000005-001-081226-02-001', 'DV001', 'SP-DM003-001', 4, 210000.00, 1, '4 chai Castrol Magnatec 5W-30 1L'),
('BG-TN-PT-KH000000006-001-081226-03-001', 'DV002', 'SP-DM001-001', 1, 110000.00, 1, '1 lọc dầu Toyota Vios'),
('BG-TN-PT-KH000000007-001-081226-04-001', 'DV006', 'SP-DM002-002', 1, 680000.00, 1, '1 bộ má phanh trước Honda City'),
('BG-TN-PT-KH000000008-001-081226-05-001', 'DV011', 'SP-DM004-002', 1, 1550000.00, 1, '1 bình Ắc quy GS 12V 60Ah');

-- 12. Phiếu Phân Công Kỹ Thuật Viên (Đúng chuyên môn từng dịch vụ)
INSERT INTO `phieu_phan_cong` (`ma_phan_cong`, `thoi_gian_phan_cong`, `thoi_gian_bat_dau`, `thoi_gian_hoan_thanh`, `trang_thai_sua`, `ghi_chu`, `ma_nhan_vien`, `ma_bao_gia`, `ma_dich_vu`) VALUES
('PC-TN-PT-KH000000001-001-011126-01-NV002-01', '2026-11-01 08:45:00', '2026-11-01 08:50:00', '2026-11-01 09:35:00', 'HOAN_THANH', 'Hoàn thành thay dầu động cơ', 'NV002', 'BG-TN-PT-KH000000001-001-011126-01-001', 'DV001'),
('PC-TN-PT-KH000000004-001-021126-01-NV007-01', '2026-11-02 08:45:00', '2026-11-02 08:50:00', '2026-11-02 09:35:00', 'HOAN_THANH', 'Hoàn thành thay ắc quy', 'NV007', 'BG-TN-PT-KH000000004-001-021126-01-001', 'DV011'),
('PC-TN-PT-KH000000007-001-031126-01-NV003-01', '2026-11-03 08:45:00', '2026-11-03 08:50:00', '2026-11-03 09:35:00', 'HOAN_THANH', 'Hoàn thành thay bóng đèn', 'NV003', 'BG-TN-PT-KH000000007-001-031126-01-001', 'DV012'),
('PC-TN-PT-KH000000003-001-041126-01-NV006-01', '2026-11-04 08:45:00', '2026-11-04 08:50:00', '2026-11-04 09:35:00', 'HOAN_THANH', 'Hoàn thành thay lọc dầu động cơ', 'NV006', 'BG-TN-PT-KH000000003-001-041126-01-001', 'DV002'),
('PC-TN-PT-KH000000006-001-051126-01-NV005-01', '2026-11-05 08:45:00', '2026-11-05 08:50:00', '2026-11-05 09:35:00', 'HOAN_THANH', 'Hoàn thành vệ sinh nội thất, kính, mâm xe', 'NV005', 'BG-TN-PT-KH000000006-001-051126-01-001', 'DV017'),
('PC-TN-PT-KH000000005-001-071126-01-NV004-01', '2026-11-07 08:45:00', '2026-11-07 08:50:00', '2026-11-07 09:35:00', 'HOAN_THANH', 'Hoàn thành thay má phanh', 'NV004', 'BG-TN-PT-KH000000005-001-071126-01-001', 'DV006'),
('PC-TN-PT-KH000000001-001-081126-01-NV006-01', '2026-11-08 08:45:00', '2026-11-08 08:50:00', '2026-11-08 09:35:00', 'HOAN_THANH', 'Hoàn thành bổ sung/thay nước làm mát', 'NV006', 'BG-TN-PT-KH000000001-001-081126-01-001', 'DV010'),
('PC-TN-PT-KH000000004-001-091126-01-NV002-01', '2026-11-09 08:45:00', '2026-11-09 08:50:00', '2026-11-09 09:35:00', 'HOAN_THANH', 'Hoàn thành thay dầu động cơ', 'NV002', 'BG-TN-PT-KH000000004-001-091126-01-001', 'DV001'),
('PC-TN-PT-KH000000007-001-101126-01-NV007-01', '2026-11-10 08:45:00', '2026-11-10 08:50:00', '2026-11-10 09:35:00', 'HOAN_THANH', 'Hoàn thành thay ắc quy', 'NV007', 'BG-TN-PT-KH000000007-001-101126-01-001', 'DV011'),
('PC-TN-PT-KH000000003-001-111126-01-NV003-01', '2026-11-11 08:45:00', '2026-11-11 08:50:00', '2026-11-11 09:35:00', 'HOAN_THANH', 'Hoàn thành thay bóng đèn', 'NV003', 'BG-TN-PT-KH000000003-001-111126-01-001', 'DV012'),
('PC-TN-PT-KH000000006-001-121126-01-NV006-01', '2026-11-12 08:45:00', '2026-11-12 08:50:00', '2026-11-12 09:35:00', 'HOAN_THANH', 'Hoàn thành thay lọc dầu động cơ', 'NV006', 'BG-TN-PT-KH000000006-001-121126-01-001', 'DV002'),
('PC-TN-PT-KH000000002-001-131126-01-NV005-01', '2026-11-13 08:45:00', '2026-11-13 08:50:00', '2026-11-13 09:35:00', 'HOAN_THANH', 'Hoàn thành vệ sinh nội thất, kính, mâm xe', 'NV005', 'BG-TN-PT-KH000000002-001-131126-01-001', 'DV017'),
('PC-TN-PT-KH000000005-001-141126-01-NV008-01', '2026-11-14 08:45:00', '2026-11-14 08:50:00', '2026-11-14 09:35:00', 'HOAN_THANH', 'Hoàn thành thay gạt mưa', 'NV008', 'BG-TN-PT-KH000000005-001-141126-01-001', 'DV018'),
('PC-TN-PT-KH000000001-001-151126-01-NV004-01', '2026-11-15 08:45:00', '2026-11-15 08:50:00', '2026-11-15 09:35:00', 'HOAN_THANH', 'Hoàn thành thay má phanh', 'NV004', 'BG-TN-PT-KH000000001-001-151126-01-001', 'DV006'),
('PC-TN-PT-KH000000004-001-161126-01-NV006-01', '2026-11-16 08:45:00', '2026-11-16 08:50:00', '2026-11-16 09:35:00', 'HOAN_THANH', 'Hoàn thành bổ sung/thay nước làm mát', 'NV006', 'BG-TN-PT-KH000000004-001-161126-01-001', 'DV010'),
('PC-TN-PT-KH000000007-001-171126-01-NV002-01', '2026-11-17 08:45:00', '2026-11-17 08:50:00', '2026-11-17 09:35:00', 'HOAN_THANH', 'Hoàn thành thay dầu động cơ', 'NV002', 'BG-TN-PT-KH000000007-001-171126-01-001', 'DV001'),
('PC-TN-PT-KH000000003-001-181126-01-NV007-01', '2026-11-18 08:45:00', '2026-11-18 08:50:00', '2026-11-18 09:35:00', 'HOAN_THANH', 'Hoàn thành thay ắc quy', 'NV007', 'BG-TN-PT-KH000000003-001-181126-01-001', 'DV011'),
('PC-TN-PT-KH000000002-001-201126-01-NV006-01', '2026-11-20 08:45:00', '2026-11-20 08:50:00', '2026-11-20 09:35:00', 'HOAN_THANH', 'Hoàn thành thay lọc dầu động cơ', 'NV006', 'BG-TN-PT-KH000000002-001-201126-01-001', 'DV002'),
('PC-TN-PT-KH000000005-001-211126-01-NV005-01', '2026-11-21 08:45:00', '2026-11-21 08:50:00', '2026-11-21 09:35:00', 'HOAN_THANH', 'Hoàn thành vệ sinh nội thất, kính, mâm xe', 'NV005', 'BG-TN-PT-KH000000005-001-211126-01-001', 'DV017'),
('PC-TN-PT-KH000000001-001-221126-01-NV008-01', '2026-11-22 08:45:00', '2026-11-22 08:50:00', '2026-11-22 09:35:00', 'HOAN_THANH', 'Hoàn thành thay gạt mưa', 'NV008', 'BG-TN-PT-KH000000001-001-221126-01-001', 'DV018'),
('PC-TN-PT-KH000000004-001-231126-01-NV004-01', '2026-11-23 08:45:00', '2026-11-23 08:50:00', '2026-11-23 09:35:00', 'HOAN_THANH', 'Hoàn thành thay má phanh', 'NV004', 'BG-TN-PT-KH000000004-001-231126-01-001', 'DV006'),
('PC-TN-PT-KH000000007-001-241126-01-NV006-01', '2026-11-24 08:45:00', '2026-11-24 08:50:00', '2026-11-24 09:35:00', 'HOAN_THANH', 'Hoàn thành bổ sung/thay nước làm mát', 'NV006', 'BG-TN-PT-KH000000007-001-241126-01-001', 'DV010'),
('PC-TN-PT-KH000000003-001-251126-01-NV002-01', '2026-11-25 08:45:00', '2026-11-25 08:50:00', '2026-11-25 09:35:00', 'HOAN_THANH', 'Hoàn thành thay dầu động cơ', 'NV002', 'BG-TN-PT-KH000000003-001-251126-01-001', 'DV001'),
('PC-TN-PT-KH000000006-001-261126-01-NV007-01', '2026-11-26 08:45:00', '2026-11-26 08:50:00', '2026-11-26 09:35:00', 'HOAN_THANH', 'Hoàn thành thay ắc quy', 'NV007', 'BG-TN-PT-KH000000006-001-261126-01-001', 'DV011'),
('PC-TN-PT-KH000000002-001-271126-01-NV003-01', '2026-11-27 08:45:00', '2026-11-27 08:50:00', '2026-11-27 09:35:00', 'HOAN_THANH', 'Hoàn thành thay bóng đèn', 'NV003', 'BG-TN-PT-KH000000002-001-271126-01-001', 'DV012'),
('PC-TN-PT-KH000000005-001-281126-01-NV006-01', '2026-11-28 08:45:00', '2026-11-28 08:50:00', '2026-11-28 09:35:00', 'HOAN_THANH', 'Hoàn thành thay lọc dầu động cơ', 'NV006', 'BG-TN-PT-KH000000005-001-281126-01-001', 'DV002'),
('PC-TN-PT-KH000000001-001-291126-01-NV005-01', '2026-11-29 08:45:00', '2026-11-29 08:50:00', '2026-11-29 09:35:00', 'HOAN_THANH', 'Hoàn thành vệ sinh nội thất, kính, mâm xe', 'NV005', 'BG-TN-PT-KH000000001-001-291126-01-001', 'DV017'),
('PC-TN-PT-KH000000004-001-301126-01-NV008-01', '2026-11-30 08:45:00', '2026-11-30 08:50:00', '2026-11-30 09:35:00', 'HOAN_THANH', 'Hoàn thành thay gạt mưa', 'NV008', 'BG-TN-PT-KH000000004-001-301126-01-001', 'DV018'),
('PC-TN-PT-KH000000001-001-011226-01-NV004-01', '2026-12-01 08:45:00', '2026-12-01 08:50:00', '2026-12-01 09:35:00', 'HOAN_THANH', 'Hoàn thành thay má phanh', 'NV004', 'BG-TN-PT-KH000000001-001-011226-01-001', 'DV006'),
('PC-TN-PT-KH000000002-001-011226-02-NV007-01', '2026-12-01 10:45:00', '2026-12-01 10:50:00', '2026-12-01 11:35:00', 'HOAN_THANH', 'Hoàn thành thay ắc quy', 'NV007', 'BG-TN-PT-KH000000002-001-011226-02-001', 'DV011'),
('PC-TN-PT-KH000000004-001-021226-01-NV006-01', '2026-12-02 08:45:00', '2026-12-02 08:50:00', '2026-12-02 09:35:00', 'HOAN_THANH', 'Hoàn thành bổ sung/thay nước làm mát', 'NV006', 'BG-TN-PT-KH000000004-001-021226-01-001', 'DV010'),
('PC-TN-PT-KH000000005-001-021226-02-NV003-01', '2026-12-02 10:45:00', '2026-12-02 10:50:00', '2026-12-02 11:35:00', 'HOAN_THANH', 'Hoàn thành thay bóng đèn', 'NV003', 'BG-TN-PT-KH000000005-001-021226-02-001', 'DV012'),
('PC-TN-PT-KH000000007-001-031226-01-NV002-01', '2026-12-03 08:45:00', '2026-12-03 08:50:00', '2026-12-03 09:35:00', 'HOAN_THANH', 'Hoàn thành thay dầu động cơ', 'NV002', 'BG-TN-PT-KH000000007-001-031226-01-001', 'DV001'),
('PC-TN-PT-KH000000008-001-031226-02-NV006-01', '2026-12-03 10:45:00', '2026-12-03 10:50:00', '2026-12-03 11:35:00', 'HOAN_THANH', 'Hoàn thành thay lọc dầu động cơ', 'NV006', 'BG-TN-PT-KH000000008-001-031226-02-001', 'DV002'),
('PC-TN-PT-KH000000002-001-041226-02-NV005-01', '2026-12-04 10:45:00', '2026-12-04 10:50:00', '2026-12-04 11:35:00', 'HOAN_THANH', 'Hoàn thành vệ sinh nội thất, kính, mâm xe', 'NV005', 'BG-TN-PT-KH000000002-001-041226-02-001', 'DV017'),
('PC-TN-PT-KH000000004-001-051226-01-NV003-01', '2026-12-05 08:45:00', '2026-12-05 08:50:00', '2026-12-05 09:35:00', 'HOAN_THANH', 'Hoàn thành thay bóng đèn', 'NV003', 'BG-TN-PT-KH000000004-001-051226-01-001', 'DV012'),
('PC-TN-PT-KH000000005-001-051226-02-NV008-01', '2026-12-05 10:45:00', '2026-12-05 10:50:00', '2026-12-05 11:35:00', 'HOAN_THANH', 'Hoàn thành thay gạt mưa', 'NV008', 'BG-TN-PT-KH000000005-001-051226-02-001', 'DV018'),
('PC-TN-PT-KH000000007-001-061226-01-NV006-01', '2026-12-06 08:45:00', '2026-12-06 08:50:00', '2026-12-06 09:35:00', 'HOAN_THANH', 'Hoàn thành thay lọc dầu động cơ', 'NV006', 'BG-TN-PT-KH000000007-001-061226-01-001', 'DV002'),
('PC-TN-PT-KH000000008-001-061226-02-NV004-01', '2026-12-06 10:45:00', '2026-12-06 10:50:00', '2026-12-06 11:35:00', 'HOAN_THANH', 'Hoàn thành thay má phanh', 'NV004', 'BG-TN-PT-KH000000008-001-061226-02-001', 'DV006'),
('PC-TN-PT-KH000000001-001-071226-01-NV005-01', '2026-12-07 08:45:00', '2026-12-07 08:50:00', '2026-12-07 09:35:00', 'HOAN_THANH', 'Hoàn thành vệ sinh nội thất, kính, mâm xe', 'NV005', 'BG-TN-PT-KH000000001-001-071226-01-001', 'DV017'),
('PC-TN-PT-KH000000002-001-071226-02-NV006-01', '2026-12-07 10:45:00', '2026-12-07 10:50:00', '2026-12-07 11:35:00', 'HOAN_THANH', 'Hoàn thành bổ sung/thay nước làm mát', 'NV006', 'BG-TN-PT-KH000000002-001-071226-02-001', 'DV010'),
('PC-TN-PT-KH000000004-001-081226-01-NV008-01', '2026-12-08 08:45:00', '2026-12-08 08:50:00', '2026-12-08 09:35:00', 'HOAN_THANH', 'Hoàn thành thay gạt mưa', 'NV008', 'BG-TN-PT-KH000000004-001-081226-01-001', 'DV018'),
('PC-TN-PT-KH000000005-001-081226-02-NV002-01', '2026-12-08 10:45:00', '2026-12-08 10:50:00', '2026-12-08 11:35:00', 'HOAN_THANH', 'Hoàn thành thay dầu động cơ', 'NV002', 'BG-TN-PT-KH000000005-001-081226-02-001', 'DV001'),
('PC-TN-PT-KH000000006-001-081226-03-NV006-01', '2026-12-08 12:45:00', '2026-12-08 12:50:00', '2026-12-08 13:35:00', 'HOAN_THANH', 'Hoàn thành thay lọc dầu động cơ', 'NV006', 'BG-TN-PT-KH000000006-001-081226-03-001', 'DV002'),
('PC-TN-PT-KH000000007-001-081226-04-NV004-01', '2026-12-08 14:45:00', '2026-12-08 14:50:00', '2026-12-08 15:35:00', 'HOAN_THANH', 'Hoàn thành thay má phanh', 'NV004', 'BG-TN-PT-KH000000007-001-081226-04-001', 'DV006'),
('PC-TN-PT-KH000000008-001-081226-05-NV002-01', '2026-12-08 16:20:00', '2026-12-08 16:23:00', '2026-12-08 16:35:00', 'HOAN_THANH', 'Hoàn thành kiểm tra chẩn đoán toàn diện xe tại xưởng', 'NV002', 'BG-TN-PT-KH000000008-001-081226-05-001', 'DV000'),
('PC-TN-PT-KH000000008-001-081226-05-NV007-01', '2026-12-08 16:45:00', '2026-12-08 16:50:00', '2026-12-08 17:35:00', 'HOAN_THANH', 'Hoàn thành thay ắc quy', 'NV007', 'BG-TN-PT-KH000000008-001-081226-05-001', 'DV011');

-- 13. Hóa Đơn Mẫu (82 hóa đơn bán hàng & dịch vụ rải đều từng ngày)
INSERT INTO `hoa_don` (`ma_hoa_don`, `loai_hoa_don`, `thoi_gian_lap`, `trang_thai_thanh_toan`, `phuong_thuc_thanh_toan`, `thoi_gian_thanh_toan`, `ghi_chu`, `ma_khach_hang`, `ma_nhan_vien`, `ma_khuyen_mai`, `ma_tiep_nhan`) VALUES
('HD-DV-KH000000001-011126-094500', 'DICH_VU', '2026-11-01 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-01 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000001', 'NV001', 'KM_DAUNHOT', 'TN-PT-KH000000001-001-011126-01'),
('HD-BH-KH000000000-011126-092515', 'BAN_HANG', '2026-11-01 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-01 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000004-021126-094500', 'DICH_VU', '2026-11-02 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-02 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000004', 'NV010', NULL, 'TN-PT-KH000000004-001-021126-01'),
('HD-BH-KH000000002-021126-092515', 'BAN_HANG', '2026-11-02 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-02 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000002', 'NV010', 'KM_CHAOMUNG', NULL),
('HD-DV-KH000000007-031126-094500', 'DICH_VU', '2026-11-03 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-03 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000007', 'NV001', NULL, 'TN-PT-KH000000007-001-031126-01'),
('HD-BH-KH000000000-031126-092515', 'BAN_HANG', '2026-11-03 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-03 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000003-041126-094500', 'DICH_VU', '2026-11-04 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-04 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000003', 'NV010', NULL, 'TN-PT-KH000000003-001-041126-01'),
('HD-BH-KH000000004-041126-092515', 'BAN_HANG', '2026-11-04 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-04 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000004', 'NV010', NULL, NULL),
('HD-DV-KH000000006-051126-094500', 'DICH_VU', '2026-11-05 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-05 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000006', 'NV001', NULL, 'TN-PT-KH000000006-001-051126-01'),
('HD-BH-KH000000000-051126-092515', 'BAN_HANG', '2026-11-05 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-05 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-BH-KH000000006-061126-092515', 'BAN_HANG', '2026-11-06 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-06 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000006', 'NV010', NULL, NULL),
('HD-DV-KH000000005-071126-094500', 'DICH_VU', '2026-11-07 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-07 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000005', 'NV001', 'KM_DAUNHOT', 'TN-PT-KH000000005-001-071126-01'),
('HD-BH-KH000000000-071126-092515', 'BAN_HANG', '2026-11-07 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-07 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000001-081126-094500', 'DICH_VU', '2026-11-08 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-08 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000001', 'NV010', NULL, 'TN-PT-KH000000001-001-081126-01'),
('HD-BH-KH000000001-081126-092515', 'BAN_HANG', '2026-11-08 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-08 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000001', 'NV010', 'KM_CHAOMUNG', NULL),
('HD-DV-KH000000004-091126-094500', 'DICH_VU', '2026-11-09 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-09 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000004', 'NV001', NULL, 'TN-PT-KH000000004-001-091126-01'),
('HD-BH-KH000000000-091126-092515', 'BAN_HANG', '2026-11-09 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-09 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', NULL, NULL),
('HD-DV-KH000000007-101126-094500', 'DICH_VU', '2026-11-10 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-10 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000007', 'NV010', 'KM_DAUNHOT', 'TN-PT-KH000000007-001-101126-01'),
('HD-BH-KH000000003-101126-092515', 'BAN_HANG', '2026-11-10 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-10 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000003', 'NV010', NULL, NULL),
('HD-DV-KH000000003-111126-094500', 'DICH_VU', '2026-11-11 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-11 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000003', 'NV001', NULL, 'TN-PT-KH000000003-001-111126-01'),
('HD-BH-KH000000000-111126-092515', 'BAN_HANG', '2026-11-11 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-11 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000006-121126-094500', 'DICH_VU', '2026-11-12 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-12 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000006', 'NV010', NULL, 'TN-PT-KH000000006-001-121126-01'),
('HD-BH-KH000000005-121126-092515', 'BAN_HANG', '2026-11-12 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-12 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000005', 'NV010', NULL, NULL),
('HD-DV-KH000000002-131126-094500', 'DICH_VU', '2026-11-13 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-13 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000002', 'NV001', 'KM_DAUNHOT', 'TN-PT-KH000000002-001-131126-01'),
('HD-BH-KH000000000-131126-092515', 'BAN_HANG', '2026-11-13 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-13 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000005-141126-094500', 'DICH_VU', '2026-11-14 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-14 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000005', 'NV010', NULL, 'TN-PT-KH000000005-001-141126-01'),
('HD-BH-KH000000007-141126-092515', 'BAN_HANG', '2026-11-14 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-14 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000007', 'NV010', 'KM_CHAOMUNG', NULL),
('HD-DV-KH000000001-151126-094500', 'DICH_VU', '2026-11-15 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-15 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000001', 'NV001', NULL, 'TN-PT-KH000000001-001-151126-01'),
('HD-BH-KH000000000-151126-092515', 'BAN_HANG', '2026-11-15 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-15 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000004-161126-094500', 'DICH_VU', '2026-11-16 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-16 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000004', 'NV010', 'KM_DAUNHOT', 'TN-PT-KH000000004-001-161126-01'),
('HD-BH-KH000000002-161126-092515', 'BAN_HANG', '2026-11-16 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-16 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000002', 'NV010', NULL, NULL),
('HD-DV-KH000000007-171126-094500', 'DICH_VU', '2026-11-17 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-17 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000007', 'NV001', NULL, 'TN-PT-KH000000007-001-171126-01'),
('HD-BH-KH000000000-171126-092515', 'BAN_HANG', '2026-11-17 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-17 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000003-181126-094500', 'DICH_VU', '2026-11-18 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-18 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000003', 'NV010', NULL, 'TN-PT-KH000000003-001-181126-01'),
('HD-BH-KH000000004-181126-092515', 'BAN_HANG', '2026-11-18 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-18 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000004', 'NV010', NULL, NULL),
('HD-BH-KH000000000-191126-092515', 'BAN_HANG', '2026-11-19 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-19 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', NULL, NULL),
('HD-DV-KH000000002-201126-094500', 'DICH_VU', '2026-11-20 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-20 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000002', 'NV010', NULL, 'TN-PT-KH000000002-001-201126-01'),
('HD-BH-KH000000006-201126-092515', 'BAN_HANG', '2026-11-20 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-20 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000006', 'NV010', 'KM_CHAOMUNG', NULL),
('HD-DV-KH000000005-211126-094500', 'DICH_VU', '2026-11-21 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-21 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000005', 'NV001', NULL, 'TN-PT-KH000000005-001-211126-01'),
('HD-BH-KH000000000-211126-092515', 'BAN_HANG', '2026-11-21 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-21 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000001-221126-094500', 'DICH_VU', '2026-11-22 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-22 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000001', 'NV010', 'KM_DAUNHOT', 'TN-PT-KH000000001-001-221126-01'),
('HD-BH-KH000000001-221126-092515', 'BAN_HANG', '2026-11-22 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-22 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000001', 'NV010', NULL, NULL),
('HD-DV-KH000000004-231126-094500', 'DICH_VU', '2026-11-23 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-23 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000004', 'NV001', NULL, 'TN-PT-KH000000004-001-231126-01'),
('HD-BH-KH000000000-231126-092515', 'BAN_HANG', '2026-11-23 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-23 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000007-241126-094500', 'DICH_VU', '2026-11-24 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-24 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000007', 'NV010', NULL, 'TN-PT-KH000000007-001-241126-01'),
('HD-BH-KH000000003-241126-092515', 'BAN_HANG', '2026-11-24 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-24 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000003', 'NV010', NULL, NULL),
('HD-DV-KH000000003-251126-094500', 'DICH_VU', '2026-11-25 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-25 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000003', 'NV001', 'KM_DAUNHOT', 'TN-PT-KH000000003-001-251126-01'),
('HD-BH-KH000000000-251126-092515', 'BAN_HANG', '2026-11-25 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-25 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000006-261126-094500', 'DICH_VU', '2026-11-26 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-26 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000006', 'NV010', NULL, 'TN-PT-KH000000006-001-261126-01'),
('HD-BH-KH000000005-261126-092515', 'BAN_HANG', '2026-11-26 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-26 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000005', 'NV010', 'KM_CHAOMUNG', NULL);
INSERT INTO `hoa_don` (`ma_hoa_don`, `loai_hoa_don`, `thoi_gian_lap`, `trang_thai_thanh_toan`, `phuong_thuc_thanh_toan`, `thoi_gian_thanh_toan`, `ghi_chu`, `ma_khach_hang`, `ma_nhan_vien`, `ma_khuyen_mai`, `ma_tiep_nhan`) VALUES
('HD-DV-KH000000002-271126-094500', 'DICH_VU', '2026-11-27 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-27 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000002', 'NV001', NULL, 'TN-PT-KH000000002-001-271126-01'),
('HD-BH-KH000000000-271126-092515', 'BAN_HANG', '2026-11-27 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-27 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000005-281126-094500', 'DICH_VU', '2026-11-28 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-28 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000005', 'NV010', NULL, 'TN-PT-KH000000005-001-281126-01'),
('HD-BH-KH000000007-281126-092515', 'BAN_HANG', '2026-11-28 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-28 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000007', 'NV010', NULL, NULL),
('HD-DV-KH000000001-291126-094500', 'DICH_VU', '2026-11-29 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-29 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000001', 'NV001', NULL, 'TN-PT-KH000000001-001-291126-01'),
('HD-BH-KH000000000-291126-092515', 'BAN_HANG', '2026-11-29 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-29 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_CHAOMUNG', NULL),
('HD-DV-KH000000004-301126-094500', 'DICH_VU', '2026-11-30 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-11-30 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000004', 'NV010', NULL, 'TN-PT-KH000000004-001-301126-01'),
('HD-BH-KH000000002-301126-092515', 'BAN_HANG', '2026-11-30 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-11-30 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000002', 'NV010', NULL, NULL),
('HD-DV-KH000000001-011226-094500', 'DICH_VU', '2026-12-01 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-01 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000001', 'NV001', 'KM_DAUNHOT', 'TN-PT-KH000000001-001-011226-01'),
('HD-DV-KH000000002-011226-114500', 'DICH_VU', '2026-12-01 11:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-01 11:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000002', 'NV010', NULL, 'TN-PT-KH000000002-001-011226-02'),
('HD-BH-KH000000000-011226-092515', 'BAN_HANG', '2026-12-01 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-01 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000004-021226-094500', 'DICH_VU', '2026-12-02 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-02 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000004', 'NV010', NULL, 'TN-PT-KH000000004-001-021226-01'),
('HD-DV-KH000000005-021226-114500', 'DICH_VU', '2026-12-02 11:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-02 11:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000005', 'NV001', NULL, 'TN-PT-KH000000005-001-021226-02'),
('HD-BH-KH000000005-021226-092515', 'BAN_HANG', '2026-12-02 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-02 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000005', 'NV010', 'KM_CHAOMUNG', NULL),
('HD-DV-KH000000007-031226-094500', 'DICH_VU', '2026-12-03 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-03 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000007', 'NV001', NULL, 'TN-PT-KH000000007-001-031226-01'),
('HD-DV-KH000000008-031226-114500', 'DICH_VU', '2026-12-03 11:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-03 11:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000008', 'NV010', NULL, 'TN-PT-KH000000008-001-031226-02'),
('HD-BH-KH000000000-031226-092515', 'BAN_HANG', '2026-12-03 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-03 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000002-041226-114500', 'DICH_VU', '2026-12-04 11:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-04 11:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000002', 'NV001', NULL, 'TN-PT-KH000000002-001-041226-02'),
('HD-BH-KH000000007-041226-092515', 'BAN_HANG', '2026-12-04 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-04 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000007', 'NV010', NULL, NULL),
('HD-DV-KH000000004-051226-094500', 'DICH_VU', '2026-12-05 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-05 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000004', 'NV001', NULL, 'TN-PT-KH000000004-001-051226-01'),
('HD-DV-KH000000005-051226-114500', 'DICH_VU', '2026-12-05 11:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-05 11:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000005', 'NV010', NULL, 'TN-PT-KH000000005-001-051226-02'),
('HD-BH-KH000000000-051226-092515', 'BAN_HANG', '2026-12-05 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-05 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000007-061226-094500', 'DICH_VU', '2026-12-06 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-06 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000007', 'NV010', NULL, 'TN-PT-KH000000007-001-061226-01'),
('HD-DV-KH000000008-061226-114500', 'DICH_VU', '2026-12-06 11:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-06 11:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000008', 'NV001', 'KM_DAUNHOT', 'TN-PT-KH000000008-001-061226-02'),
('HD-BH-KH000000009-061226-092515', 'BAN_HANG', '2026-12-06 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-06 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000009', 'NV010', NULL, NULL),
('HD-DV-KH000000001-071226-094500', 'DICH_VU', '2026-12-07 09:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-07 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000001', 'NV001', 'KM_DAUNHOT', 'TN-PT-KH000000001-001-071226-01'),
('HD-DV-KH000000002-071226-114500', 'DICH_VU', '2026-12-07 11:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-07 11:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000002', 'NV010', NULL, 'TN-PT-KH000000002-001-071226-02'),
('HD-BH-KH000000000-071226-092515', 'BAN_HANG', '2026-12-07 09:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-07 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_TRIAN', NULL),
('HD-DV-KH000000004-081226-094500', 'DICH_VU', '2026-12-08 09:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-08 09:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000004', 'NV010', NULL, 'TN-PT-KH000000004-001-081226-01'),
('HD-DV-KH000000005-081226-114500', 'DICH_VU', '2026-12-08 11:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-08 11:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000005', 'NV001', NULL, 'TN-PT-KH000000005-001-081226-02'),
('HD-BH-KH000000002-081226-092515', 'BAN_HANG', '2026-12-08 09:25:15', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-08 09:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000002', 'NV010', 'KM_CHAOMUNG', NULL),
('HD-BH-KH000000000-081226-132515', 'BAN_HANG', '2026-12-08 13:25:15', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-08 13:28:15', 'Bán lẻ phụ tùng tại quầy POS', 'KH000000000', 'NV001', 'KM_CHAOMUNG', NULL),
('HD-DV-KH000000006-081226-134500', 'DICH_VU', '2026-12-08 13:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-08 13:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000006', 'NV010', NULL, 'TN-PT-KH000000006-001-081226-03'),
('HD-DV-KH000000007-081226-154500', 'DICH_VU', '2026-12-08 15:45:00', 'DA_THANH_TOAN', 'CHUYEN_KHOAN', '2026-12-08 15:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000007', 'NV001', NULL, 'TN-PT-KH000000007-001-081226-04'),
('HD-DV-KH000000008-081226-174500', 'DICH_VU', '2026-12-08 17:45:00', 'DA_THANH_TOAN', 'TIEN_MAT', '2026-12-08 17:50:00', 'Thanh toán dịch vụ sửa chữa tại gara', 'KH000000008', 'NV010', NULL, 'TN-PT-KH000000008-001-081226-05');

-- 14. Chi Tiết Hóa Đơn Mẫu
INSERT INTO `chi_tiet_hoa_don` (`ma_hoa_don`, `loai_hang_muc`, `ma_dich_vu`, `ma_san_pham`, `so_luong`, `don_gia`) VALUES
('HD-DV-KH000000001-011126-094500', 'DICH_VU', 'DV001', NULL, 1, 80000.00),
('HD-DV-KH000000001-011126-094500', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000000-011126-092515', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000000-011126-092515', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-DV-KH000000004-021126-094500', 'DICH_VU', 'DV011', NULL, 1, 50000.00),
('HD-DV-KH000000004-021126-094500', 'SAN_PHAM', NULL, 'SP-DM004-002', 1, 1550000.00),
('HD-BH-KH000000002-021126-092515', 'SAN_PHAM', NULL, 'SP-DM003-002', 4, 235000.00),
('HD-BH-KH000000002-021126-092515', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00),
('HD-DV-KH000000007-031126-094500', 'DICH_VU', 'DV012', NULL, 1, 40000.00),
('HD-DV-KH000000007-031126-094500', 'SAN_PHAM', NULL, 'SP-DM004-006', 1, 480000.00),
('HD-BH-KH000000000-031126-092515', 'SAN_PHAM', NULL, 'SP-DM004-001', 1, 1200000.00),
('HD-BH-KH000000000-031126-092515', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-DV-KH000000003-041126-094500', 'DICH_VU', 'DV002', NULL, 1, 50000.00),
('HD-DV-KH000000003-041126-094500', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-BH-KH000000004-041126-092515', 'SAN_PHAM', NULL, 'SP-DM003-005', 2, 115000.00),
('HD-BH-KH000000004-041126-092515', 'SAN_PHAM', NULL, 'SP-DM006-008', 1, 125000.00),
('HD-DV-KH000000006-051126-094500', 'DICH_VU', 'DV017', NULL, 1, 200000.00),
('HD-BH-KH000000000-051126-092515', 'SAN_PHAM', NULL, 'SP-DM001-007', 4, 100000.00),
('HD-BH-KH000000000-051126-092515', 'SAN_PHAM', NULL, 'SP-DM006-001', 1, 120000.00),
('HD-BH-KH000000006-061126-092515', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000006-061126-092515', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-DV-KH000000005-071126-094500', 'DICH_VU', 'DV006', NULL, 1, 150000.00),
('HD-DV-KH000000005-071126-094500', 'SAN_PHAM', NULL, 'SP-DM002-002', 1, 680000.00),
('HD-BH-KH000000000-071126-092515', 'SAN_PHAM', NULL, 'SP-DM003-002', 4, 235000.00),
('HD-BH-KH000000000-071126-092515', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00),
('HD-DV-KH000000001-081126-094500', 'DICH_VU', 'DV010', NULL, 1, 70000.00),
('HD-DV-KH000000001-081126-094500', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-BH-KH000000001-081126-092515', 'SAN_PHAM', NULL, 'SP-DM004-001', 1, 1200000.00),
('HD-BH-KH000000001-081126-092515', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-DV-KH000000004-091126-094500', 'DICH_VU', 'DV001', NULL, 1, 80000.00),
('HD-DV-KH000000004-091126-094500', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000000-091126-092515', 'SAN_PHAM', NULL, 'SP-DM003-005', 2, 115000.00),
('HD-BH-KH000000000-091126-092515', 'SAN_PHAM', NULL, 'SP-DM006-008', 1, 125000.00),
('HD-DV-KH000000007-101126-094500', 'DICH_VU', 'DV011', NULL, 1, 50000.00),
('HD-DV-KH000000007-101126-094500', 'SAN_PHAM', NULL, 'SP-DM004-002', 1, 1550000.00),
('HD-BH-KH000000003-101126-092515', 'SAN_PHAM', NULL, 'SP-DM001-007', 4, 100000.00),
('HD-BH-KH000000003-101126-092515', 'SAN_PHAM', NULL, 'SP-DM006-001', 1, 120000.00),
('HD-DV-KH000000003-111126-094500', 'DICH_VU', 'DV012', NULL, 1, 40000.00),
('HD-DV-KH000000003-111126-094500', 'SAN_PHAM', NULL, 'SP-DM004-006', 1, 480000.00),
('HD-BH-KH000000000-111126-092515', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000000-111126-092515', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-DV-KH000000006-121126-094500', 'DICH_VU', 'DV002', NULL, 1, 50000.00),
('HD-DV-KH000000006-121126-094500', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-BH-KH000000005-121126-092515', 'SAN_PHAM', NULL, 'SP-DM003-002', 4, 235000.00),
('HD-BH-KH000000005-121126-092515', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00),
('HD-DV-KH000000002-131126-094500', 'DICH_VU', 'DV017', NULL, 1, 200000.00),
('HD-BH-KH000000000-131126-092515', 'SAN_PHAM', NULL, 'SP-DM004-001', 1, 1200000.00),
('HD-BH-KH000000000-131126-092515', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-DV-KH000000005-141126-094500', 'DICH_VU', 'DV018', NULL, 1, 30000.00),
('HD-DV-KH000000005-141126-094500', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00);
INSERT INTO `chi_tiet_hoa_don` (`ma_hoa_don`, `loai_hang_muc`, `ma_dich_vu`, `ma_san_pham`, `so_luong`, `don_gia`) VALUES
('HD-BH-KH000000007-141126-092515', 'SAN_PHAM', NULL, 'SP-DM003-005', 2, 115000.00),
('HD-BH-KH000000007-141126-092515', 'SAN_PHAM', NULL, 'SP-DM006-008', 1, 125000.00),
('HD-DV-KH000000001-151126-094500', 'DICH_VU', 'DV006', NULL, 1, 150000.00),
('HD-DV-KH000000001-151126-094500', 'SAN_PHAM', NULL, 'SP-DM002-002', 1, 680000.00),
('HD-BH-KH000000000-151126-092515', 'SAN_PHAM', NULL, 'SP-DM001-007', 4, 100000.00),
('HD-BH-KH000000000-151126-092515', 'SAN_PHAM', NULL, 'SP-DM006-001', 1, 120000.00),
('HD-DV-KH000000004-161126-094500', 'DICH_VU', 'DV010', NULL, 1, 70000.00),
('HD-DV-KH000000004-161126-094500', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-BH-KH000000002-161126-092515', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000002-161126-092515', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-DV-KH000000007-171126-094500', 'DICH_VU', 'DV001', NULL, 1, 80000.00),
('HD-DV-KH000000007-171126-094500', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000000-171126-092515', 'SAN_PHAM', NULL, 'SP-DM003-002', 4, 235000.00),
('HD-BH-KH000000000-171126-092515', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00),
('HD-DV-KH000000003-181126-094500', 'DICH_VU', 'DV011', NULL, 1, 50000.00),
('HD-DV-KH000000003-181126-094500', 'SAN_PHAM', NULL, 'SP-DM004-002', 1, 1550000.00),
('HD-BH-KH000000004-181126-092515', 'SAN_PHAM', NULL, 'SP-DM004-001', 1, 1200000.00),
('HD-BH-KH000000004-181126-092515', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-BH-KH000000000-191126-092515', 'SAN_PHAM', NULL, 'SP-DM003-005', 2, 115000.00),
('HD-BH-KH000000000-191126-092515', 'SAN_PHAM', NULL, 'SP-DM006-008', 1, 125000.00),
('HD-DV-KH000000002-201126-094500', 'DICH_VU', 'DV002', NULL, 1, 50000.00),
('HD-DV-KH000000002-201126-094500', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-BH-KH000000006-201126-092515', 'SAN_PHAM', NULL, 'SP-DM001-007', 4, 100000.00),
('HD-BH-KH000000006-201126-092515', 'SAN_PHAM', NULL, 'SP-DM006-001', 1, 120000.00),
('HD-DV-KH000000005-211126-094500', 'DICH_VU', 'DV017', NULL, 1, 200000.00),
('HD-BH-KH000000000-211126-092515', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000000-211126-092515', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-DV-KH000000001-221126-094500', 'DICH_VU', 'DV018', NULL, 1, 30000.00),
('HD-DV-KH000000001-221126-094500', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00),
('HD-BH-KH000000001-221126-092515', 'SAN_PHAM', NULL, 'SP-DM003-002', 4, 235000.00),
('HD-BH-KH000000001-221126-092515', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00),
('HD-DV-KH000000004-231126-094500', 'DICH_VU', 'DV006', NULL, 1, 150000.00),
('HD-DV-KH000000004-231126-094500', 'SAN_PHAM', NULL, 'SP-DM002-002', 1, 680000.00),
('HD-BH-KH000000000-231126-092515', 'SAN_PHAM', NULL, 'SP-DM004-001', 1, 1200000.00),
('HD-BH-KH000000000-231126-092515', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-DV-KH000000007-241126-094500', 'DICH_VU', 'DV010', NULL, 1, 70000.00),
('HD-DV-KH000000007-241126-094500', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-BH-KH000000003-241126-092515', 'SAN_PHAM', NULL, 'SP-DM003-005', 2, 115000.00),
('HD-BH-KH000000003-241126-092515', 'SAN_PHAM', NULL, 'SP-DM006-008', 1, 125000.00),
('HD-DV-KH000000003-251126-094500', 'DICH_VU', 'DV001', NULL, 1, 80000.00),
('HD-DV-KH000000003-251126-094500', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000000-251126-092515', 'SAN_PHAM', NULL, 'SP-DM001-007', 4, 100000.00),
('HD-BH-KH000000000-251126-092515', 'SAN_PHAM', NULL, 'SP-DM006-001', 1, 120000.00),
('HD-DV-KH000000006-261126-094500', 'DICH_VU', 'DV011', NULL, 1, 50000.00),
('HD-DV-KH000000006-261126-094500', 'SAN_PHAM', NULL, 'SP-DM004-002', 1, 1550000.00),
('HD-BH-KH000000005-261126-092515', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000005-261126-092515', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-DV-KH000000002-271126-094500', 'DICH_VU', 'DV012', NULL, 1, 40000.00),
('HD-DV-KH000000002-271126-094500', 'SAN_PHAM', NULL, 'SP-DM004-006', 1, 480000.00),
('HD-BH-KH000000000-271126-092515', 'SAN_PHAM', NULL, 'SP-DM003-002', 4, 235000.00);
INSERT INTO `chi_tiet_hoa_don` (`ma_hoa_don`, `loai_hang_muc`, `ma_dich_vu`, `ma_san_pham`, `so_luong`, `don_gia`) VALUES
('HD-BH-KH000000000-271126-092515', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00),
('HD-DV-KH000000005-281126-094500', 'DICH_VU', 'DV002', NULL, 1, 50000.00),
('HD-DV-KH000000005-281126-094500', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-BH-KH000000007-281126-092515', 'SAN_PHAM', NULL, 'SP-DM004-001', 1, 1200000.00),
('HD-BH-KH000000007-281126-092515', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-DV-KH000000001-291126-094500', 'DICH_VU', 'DV017', NULL, 1, 200000.00),
('HD-BH-KH000000000-291126-092515', 'SAN_PHAM', NULL, 'SP-DM003-005', 2, 115000.00),
('HD-BH-KH000000000-291126-092515', 'SAN_PHAM', NULL, 'SP-DM006-008', 1, 125000.00),
('HD-DV-KH000000004-301126-094500', 'DICH_VU', 'DV018', NULL, 1, 30000.00),
('HD-DV-KH000000004-301126-094500', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00),
('HD-BH-KH000000002-301126-092515', 'SAN_PHAM', NULL, 'SP-DM001-007', 4, 100000.00),
('HD-BH-KH000000002-301126-092515', 'SAN_PHAM', NULL, 'SP-DM006-001', 1, 120000.00),
('HD-DV-KH000000001-011226-094500', 'DICH_VU', 'DV006', NULL, 1, 150000.00),
('HD-DV-KH000000001-011226-094500', 'SAN_PHAM', NULL, 'SP-DM002-002', 1, 680000.00),
('HD-DV-KH000000002-011226-114500', 'DICH_VU', 'DV011', NULL, 1, 50000.00),
('HD-DV-KH000000002-011226-114500', 'SAN_PHAM', NULL, 'SP-DM004-002', 1, 1550000.00),
('HD-BH-KH000000000-011226-092515', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000000-011226-092515', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-DV-KH000000004-021226-094500', 'DICH_VU', 'DV010', NULL, 1, 70000.00),
('HD-DV-KH000000004-021226-094500', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-DV-KH000000005-021226-114500', 'DICH_VU', 'DV012', NULL, 1, 40000.00),
('HD-DV-KH000000005-021226-114500', 'SAN_PHAM', NULL, 'SP-DM004-006', 1, 480000.00),
('HD-BH-KH000000005-021226-092515', 'SAN_PHAM', NULL, 'SP-DM003-002', 4, 235000.00),
('HD-BH-KH000000005-021226-092515', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00),
('HD-DV-KH000000007-031226-094500', 'DICH_VU', 'DV001', NULL, 1, 80000.00),
('HD-DV-KH000000007-031226-094500', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-DV-KH000000008-031226-114500', 'DICH_VU', 'DV002', NULL, 1, 50000.00),
('HD-DV-KH000000008-031226-114500', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-BH-KH000000000-031226-092515', 'SAN_PHAM', NULL, 'SP-DM004-001', 1, 1200000.00),
('HD-BH-KH000000000-031226-092515', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-DV-KH000000002-041226-114500', 'DICH_VU', 'DV017', NULL, 1, 200000.00),
('HD-BH-KH000000007-041226-092515', 'SAN_PHAM', NULL, 'SP-DM003-005', 2, 115000.00),
('HD-BH-KH000000007-041226-092515', 'SAN_PHAM', NULL, 'SP-DM006-008', 1, 125000.00),
('HD-DV-KH000000004-051226-094500', 'DICH_VU', 'DV012', NULL, 1, 40000.00),
('HD-DV-KH000000004-051226-094500', 'SAN_PHAM', NULL, 'SP-DM004-006', 1, 480000.00),
('HD-DV-KH000000005-051226-114500', 'DICH_VU', 'DV018', NULL, 1, 30000.00),
('HD-DV-KH000000005-051226-114500', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00),
('HD-BH-KH000000000-051226-092515', 'SAN_PHAM', NULL, 'SP-DM001-007', 4, 100000.00),
('HD-BH-KH000000000-051226-092515', 'SAN_PHAM', NULL, 'SP-DM006-001', 1, 120000.00),
('HD-DV-KH000000007-061226-094500', 'DICH_VU', 'DV002', NULL, 1, 50000.00),
('HD-DV-KH000000007-061226-094500', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-DV-KH000000008-061226-114500', 'DICH_VU', 'DV006', NULL, 1, 150000.00),
('HD-DV-KH000000008-061226-114500', 'SAN_PHAM', NULL, 'SP-DM002-002', 1, 680000.00),
('HD-BH-KH000000009-061226-092515', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000009-061226-092515', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-DV-KH000000001-071226-094500', 'DICH_VU', 'DV017', NULL, 1, 200000.00),
('HD-DV-KH000000002-071226-114500', 'DICH_VU', 'DV010', NULL, 1, 70000.00),
('HD-DV-KH000000002-071226-114500', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-BH-KH000000000-071226-092515', 'SAN_PHAM', NULL, 'SP-DM003-002', 4, 235000.00),
('HD-BH-KH000000000-071226-092515', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00);
INSERT INTO `chi_tiet_hoa_don` (`ma_hoa_don`, `loai_hang_muc`, `ma_dich_vu`, `ma_san_pham`, `so_luong`, `don_gia`) VALUES
('HD-DV-KH000000004-081226-094500', 'DICH_VU', 'DV018', NULL, 1, 30000.00),
('HD-DV-KH000000004-081226-094500', 'SAN_PHAM', NULL, 'SP-DM006-009', 1, 250000.00),
('HD-DV-KH000000005-081226-114500', 'DICH_VU', 'DV001', NULL, 1, 80000.00),
('HD-DV-KH000000005-081226-114500', 'SAN_PHAM', NULL, 'SP-DM003-001', 4, 210000.00),
('HD-BH-KH000000002-081226-092515', 'SAN_PHAM', NULL, 'SP-DM004-001', 1, 1200000.00),
('HD-BH-KH000000002-081226-092515', 'SAN_PHAM', NULL, 'SP-DM003-004', 2, 100000.00),
('HD-BH-KH000000000-081226-132515', 'SAN_PHAM', NULL, 'SP-DM003-005', 2, 115000.00),
('HD-BH-KH000000000-081226-132515', 'SAN_PHAM', NULL, 'SP-DM006-008', 1, 125000.00),
('HD-DV-KH000000006-081226-134500', 'DICH_VU', 'DV002', NULL, 1, 50000.00),
('HD-DV-KH000000006-081226-134500', 'SAN_PHAM', NULL, 'SP-DM001-001', 1, 110000.00),
('HD-DV-KH000000007-081226-154500', 'DICH_VU', 'DV006', NULL, 1, 150000.00),
('HD-DV-KH000000007-081226-154500', 'SAN_PHAM', NULL, 'SP-DM002-002', 1, 680000.00),
('HD-DV-KH000000008-081226-174500', 'DICH_VU', 'DV011', NULL, 1, 50000.00),
('HD-DV-KH000000008-081226-174500', 'SAN_PHAM', NULL, 'SP-DM004-002', 1, 1550000.00);
