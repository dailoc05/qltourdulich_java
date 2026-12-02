package com.tourbooking.listener;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

import com.tourbooking.util.DBConnection;

@WebListener
public class AppStartupListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("TourBooking App Started. Checking if sample data exists...");
        
        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) return;
            
            // Kiem tra xem TOUR03 da co chua
            boolean exists = false;
            String checkSql = "SELECT count(*) FROM Tour WHERE ma_tour = 'TOUR03'";
            try (PreparedStatement ps = conn.prepareStatement(checkSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next() && rs.getInt(1) > 0) {
                    exists = true;
                }
            }
            
            if (!exists) {
                System.out.println("Skipping sample data insertion because it was disabled.");
                /*
                System.out.println("Inserting sample data...");
                String[] tours = {
                    "INSERT IGNORE INTO Tour (ma_tour, ten_tour, diem_den, mo_ta, gia_tour, so_ngay, tong_so_cho, so_cho_con_lai, ngay_khoi_hanh, hinh_anh, trang_thai) VALUES ('TOUR03', 'Săn mây Tà Xùa', 'Sơn La', 'Trải nghiệm săn mây hùng vĩ...', 2500000, 2, 16, 16, DATE_ADD(CURDATE(), INTERVAL 5 DAY), 'taxua.jpg', 'MO_BAN')",
                    "INSERT IGNORE INTO Tour (ma_tour, ten_tour, diem_den, mo_ta, gia_tour, so_ngay, tong_so_cho, so_cho_con_lai, ngay_khoi_hanh, hinh_anh, trang_thai) VALUES ('TOUR04', 'Lạc bước Đà Lạt mộng mơ', 'Đà Lạt', 'Khám phá thành phố ngàn hoa...', 4200000, 3, 20, 20, DATE_ADD(CURDATE(), INTERVAL 15 DAY), 'dalat.jpg', 'MO_BAN')",
                    "INSERT IGNORE INTO Tour (ma_tour, ten_tour, diem_den, mo_ta, gia_tour, so_ngay, tong_so_cho, so_cho_con_lai, ngay_khoi_hanh, hinh_anh, trang_thai) VALUES ('TOUR05', 'Hành trình di sản Miền Trung', 'Huế', 'Khám phá cố đô, lăng tẩm và ẩm thực độc đáo...', 5500000, 4, 25, 25, DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'hue.jpg', 'MO_BAN')",
                    "INSERT IGNORE INTO Tour (ma_tour, ten_tour, diem_den, mo_ta, gia_tour, so_ngay, tong_so_cho, so_cho_con_lai, ngay_khoi_hanh, hinh_anh, trang_thai) VALUES ('TOUR06', 'Vịnh Hạ Long kỳ quan thế giới', 'Hạ Long', 'Du thuyền Hạ Long đẳng cấp 5 sao...', 3800000, 2, 30, 30, DATE_ADD(CURDATE(), INTERVAL 12 DAY), 'halong.jpg', 'MO_BAN')"
                };

                String[] users = {
                    "INSERT IGNORE INTO TaiKhoan (ho_ten, email, mat_khau, so_dien_thoai, vai_tro) VALUES ('Kế Toán Viên', 'ketoan@tourbooking.com', '$2a$10$vN0vH/M233M0Q3p.Wq4yqezr04sUfJtP1ZtD0wZgW2v4fC/xXjG/e', '0988888888', 'ACCOUNTANT')",
                    "INSERT IGNORE INTO TaiKhoan (ho_ten, email, mat_khau, so_dien_thoai, vai_tro) VALUES ('Nhân Viên Sale', 'sale@tourbooking.com', '$2a$10$vN0vH/M233M0Q3p.Wq4yqezr04sUfJtP1ZtD0wZgW2v4fC/xXjG/e', '0977777777', 'TOUR_MANAGER')",
                    "INSERT IGNORE INTO TaiKhoan (ho_ten, email, mat_khau, so_dien_thoai, vai_tro) VALUES ('Khách Hàng Vip', 'vip@gmail.com', '$2a$10$vN0vH/M233M0Q3p.Wq4yqezr04sUfJtP1ZtD0wZgW2v4fC/xXjG/e', '0922222222', 'CUSTOMER')"
                };
                
                for (String sql : tours) {
                    try (PreparedStatement ps = conn.prepareStatement(sql)) { ps.executeUpdate(); }
                }
                for (String sql : users) {
                    try (PreparedStatement ps = conn.prepareStatement(sql)) { ps.executeUpdate(); }
                }
                System.out.println("Inserted sample data successfully.");
                */
            } else {
                System.out.println("Sample data already exists.");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
}
