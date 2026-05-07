USE RikkeiClinicDB;

DELIMITER //
CREATE PROCEDURE sp_TinhTienXuatVien(
    IN p_TongChiPhi DECIMAL(18,2),
    IN p_DienBenhNhan VARCHAR(20),
    OUT p_TienPhaiThu DECIMAL(18,2),
    OUT p_ThongBao VARCHAR(100)
)
BEGIN
    IF p_TongChiPhi < 0 THEN
        SET p_TienPhaiThu = 0;
        SET p_ThongBao = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        CASE p_DienBenhNhan
            WHEN 'BHYT' THEN 
                SET p_TienPhaiThu = p_TongChiPhi * 0.20;
            WHEN 'VIP' THEN 
                SET p_TienPhaiThu = p_TongChiPhi * 0.90;
            WHEN 'THUONG' THEN 
                SET p_TienPhaiThu = p_TongChiPhi;
            ELSE 
                SET p_TienPhaiThu = p_TongChiPhi;
        END CASE;
        SET p_ThongBao = 'Đã tính toán xong';
    END IF;
END //
DELIMITER ;

CALL sp_TinhTienXuatVien(1000000, 'BHYT', @TienThu, @Msg);
SELECT 'Test BHYT' AS Kich_Ban, @TienThu AS Tien_Phai_Thu, @Msg AS Trang_Thai;

CALL sp_TinhTienXuatVien(1000000, 'VIP', @TienThu, @Msg);
SELECT 'Test VIP' AS Kich_Ban, @TienThu AS Tien_Phai_Thu, @Msg AS Trang_Thai;

CALL sp_TinhTienXuatVien(1000000, 'THUONG', @TienThu, @Msg);
SELECT 'Test THUONG' AS Kich_Ban, @TienThu AS Tien_Phai_Thu, @Msg AS Trang_Thai;

CALL sp_TinhTienXuatVien(-500000, 'BHYT', @TienThu, @Msg);
SELECT 'Test Nhập Lỗi' AS Kich_Ban, @TienThu AS Tien_Phai_Thu, @Msg AS Trang_Thai;