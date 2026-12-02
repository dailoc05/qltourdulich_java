package com.tourbooking.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import org.mindrot.jbcrypt.BCrypt;

import com.tourbooking.model.User;
import com.tourbooking.util.DBConnection;

public class UserDAO {

    public User login(String email, String password) {
        User user = null;
        String sql = "SELECT * FROM TaiKhoan WHERE email = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String storedHash = rs.getString("mat_khau");
                    boolean passwordMatch = false;
                    
                    if (storedHash != null) {
                        if (storedHash.startsWith("$2a$") || storedHash.startsWith("$2b$") || storedHash.startsWith("$2y$")) {
                            try {
                                passwordMatch = BCrypt.checkpw(password, storedHash);
                            } catch (IllegalArgumentException e) {
                                passwordMatch = false;
                            }
                        } else {
                            // Fallback to plain text for old database entries
                            passwordMatch = storedHash.equals(password);
                        }
                    }

                    if (passwordMatch) {
                        user = new User();
                        user.setId(rs.getInt("id"));
                        user.setHoTen(rs.getString("ho_ten"));
                        user.setEmail(rs.getString("email"));
                        user.setSoDienThoai(rs.getString("so_dien_thoai"));
                        user.setDiaChi(rs.getString("dia_chi"));
                        user.setVaiTro(rs.getString("vai_tro"));
                        user.setPhongBan(rs.getString("phong_ban"));
                        user.setTrangThai(rs.getString("trang_thai"));
                        user.setHangThanhVien(rs.getString("hang_thanh_vien"));
                        user.setTongChiTieu(rs.getBigDecimal("tong_chi_tieu"));
                        user.setNgayTao(rs.getTimestamp("ngay_tao"));
                        user.setGioiTinh(rs.getString("gioi_tinh"));
                        user.setNgaySinh(rs.getDate("ngay_sinh"));
                        user.setAvatar(rs.getString("avatar"));
                        user.setCccd(rs.getString("cccd"));
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }

    public boolean checkEmailExists(String email) {
        String sql = "SELECT id FROM TaiKhoan WHERE email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean registerCustomer(User user) {
        String sql = "INSERT INTO TaiKhoan (ho_ten, email, mat_khau, so_dien_thoai, dia_chi, vai_tro) VALUES (?, ?, ?, ?, ?, 'CUSTOMER')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            String hashedPwd = BCrypt.hashpw(user.getMatKhau(), BCrypt.gensalt(10));
            
            ps.setString(1, user.getHoTen());
            ps.setString(2, user.getEmail());
            ps.setString(3, hashedPwd);
            ps.setString(4, user.getSoDienThoai());
            ps.setString(5, user.getDiaChi());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean adminCreateUser(User user) {
        String sql = "INSERT INTO TaiKhoan (ho_ten, email, mat_khau, so_dien_thoai, dia_chi, vai_tro, phong_ban, hang_thanh_vien, trang_thai, gioi_tinh, ngay_sinh) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            
            String hashedPwd = BCrypt.hashpw(user.getMatKhau(), BCrypt.gensalt(10));
            
            ps.setString(1, user.getHoTen());
            ps.setString(2, user.getEmail());
            ps.setString(3, hashedPwd);
            ps.setString(4, user.getSoDienThoai());
            ps.setString(5, user.getDiaChi());
            ps.setString(6, user.getVaiTro());
            
            if (user.getPhongBan() == null || user.getPhongBan().trim().isEmpty() || "NONE".equals(user.getPhongBan())) {
                ps.setNull(7, java.sql.Types.VARCHAR);
            } else {
                ps.setString(7, user.getPhongBan());
            }
            
            ps.setString(8, user.getHangThanhVien());
            ps.setString(9, user.getTrangThai() != null ? user.getTrangThai() : "HOAT_DONG");
            ps.setString(10, user.getGioiTinh());
            ps.setDate(11, user.getNgaySinh());
            
            int affectedRows = ps.executeUpdate();
            if (affectedRows > 0) {
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean adminUpdateUser(User user, boolean updatePassword) {
        StringBuilder sql = new StringBuilder("UPDATE TaiKhoan SET ho_ten=?, email=?, so_dien_thoai=?, dia_chi=?, vai_tro=?, phong_ban=?, hang_thanh_vien=?, trang_thai=?, gioi_tinh=?, ngay_sinh=?");
        if (updatePassword) {
            sql.append(", mat_khau=?");
        }
        sql.append(" WHERE id=?");
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            ps.setString(1, user.getHoTen());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getSoDienThoai());
            ps.setString(4, user.getDiaChi());
            ps.setString(5, user.getVaiTro());
            
            if (user.getPhongBan() == null || user.getPhongBan().trim().isEmpty() || "NONE".equals(user.getPhongBan())) {
                ps.setNull(6, java.sql.Types.VARCHAR);
            } else {
                ps.setString(6, user.getPhongBan());
            }
            
            ps.setString(7, user.getHangThanhVien() != null ? user.getHangThanhVien() : "NONE");
            ps.setString(8, user.getTrangThai() != null ? user.getTrangThai() : "HOAT_DONG");
            ps.setString(9, user.getGioiTinh());
            ps.setDate(10, user.getNgaySinh());
            
            int pIndex = 11;
            if (updatePassword) {
                String hashedPwd = BCrypt.hashpw(user.getMatKhau(), BCrypt.gensalt(10));
                ps.setString(pIndex++, hashedPwd);
            }
            ps.setInt(pIndex, user.getId());
            
            int affectedRows = ps.executeUpdate();
            if (affectedRows > 0) {
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public java.util.List<User> getAllUsers() {
        java.util.List<User> users = new java.util.ArrayList<>();
        String sql = "SELECT t.* FROM TaiKhoan t " +
                     "ORDER BY t.ngay_tao DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setHoTen(rs.getString("ho_ten"));
                user.setEmail(rs.getString("email"));
                user.setSoDienThoai(rs.getString("so_dien_thoai"));
                user.setDiaChi(rs.getString("dia_chi"));
                user.setVaiTro(rs.getString("vai_tro"));
                user.setPhongBan(rs.getString("phong_ban"));
                user.setTrangThai(rs.getString("trang_thai"));
                user.setHangThanhVien(rs.getString("hang_thanh_vien"));
                user.setTongChiTieu(rs.getBigDecimal("tong_chi_tieu"));
                user.setNgayTao(rs.getTimestamp("ngay_tao"));
                user.setGioiTinh(rs.getString("gioi_tinh"));
                user.setNgaySinh(rs.getDate("ngay_sinh"));
                user.setAvatar(rs.getString("avatar"));
                user.setCccd(rs.getString("cccd"));
                
                
                users.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }
    
    public java.util.List<User> searchAdminUsers(String keyword, String role, String tier) {
        java.util.List<User> users = new java.util.ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT t.* FROM TaiKhoan t ");
        sql.append("WHERE 1=1");
        java.util.List<Object> params = new java.util.ArrayList<>();
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (t.ho_ten LIKE ? OR t.email LIKE ? OR t.so_dien_thoai LIKE ?)");
            String searchPattern = "%" + keyword.trim() + "%";
            params.add(searchPattern);
            params.add(searchPattern);
            params.add(searchPattern);
        }
        
        if (role != null && !role.trim().isEmpty()) {
            sql.append(" AND t.vai_tro = ?");
            params.add(role);
        }
        
        if (tier != null && !tier.trim().isEmpty()) {
            sql.append(" AND t.hang_thanh_vien = ?");
            params.add(tier);
        }
        
        sql.append(" ORDER BY t.ngay_tao DESC");
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setHoTen(rs.getString("ho_ten"));
                    user.setEmail(rs.getString("email"));
                    user.setSoDienThoai(rs.getString("so_dien_thoai"));
                    user.setDiaChi(rs.getString("dia_chi"));
                    user.setVaiTro(rs.getString("vai_tro"));
                    user.setPhongBan(rs.getString("phong_ban"));
                    user.setTrangThai(rs.getString("trang_thai"));
                    user.setHangThanhVien(rs.getString("hang_thanh_vien"));
                    user.setTongChiTieu(rs.getBigDecimal("tong_chi_tieu"));
                    user.setNgayTao(rs.getTimestamp("ngay_tao"));
                    user.setGioiTinh(rs.getString("gioi_tinh"));
                    user.setNgaySinh(rs.getDate("ngay_sinh"));
                    user.setAvatar(rs.getString("avatar"));
                    user.setCccd(rs.getString("cccd"));
                    
                    
                    users.add(user);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }

    public boolean updateUserRole(int id, String vaiTro, String phongBan) {
        String sql = "UPDATE TaiKhoan SET vai_tro = ?, phong_ban = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, vaiTro);
            if (phongBan == null || phongBan.trim().isEmpty() || phongBan.equals("NULL")) {
                ps.setNull(2, java.sql.Types.VARCHAR);
            } else {
                ps.setString(2, phongBan);
            }
            ps.setInt(3, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean toggleUserStatus(int id) {
        String sql = "UPDATE TaiKhoan SET trang_thai = IF(trang_thai = 'HOAT_DONG', 'KHOA', 'HOAT_DONG') WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    /** Cập nhật hạng thành viên và tổng chi tiêu sau khi booking hoàn tất */
    public void recalcHangThanhVien(int userId) {
        // Tính tổng chi tiêu từ các đơn đã xác nhận
        String sqlTotal = "SELECT COALESCE(SUM(tong_tien - COALESCE(giam_gia, 0)), 0) AS total " +
                          "FROM DatTour WHERE tai_khoan_id = ? AND trang_thai = 'HOAN_THANH'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sqlTotal)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    java.math.BigDecimal total = rs.getBigDecimal("total");
                    if (total == null) total = java.math.BigDecimal.ZERO;
                    String hang;
                    if (total.compareTo(new java.math.BigDecimal("100000000")) >= 0) hang = "KIM_CUONG";
                    else if (total.compareTo(new java.math.BigDecimal("30000000")) >= 0) hang = "VANG";
                    else if (total.compareTo(new java.math.BigDecimal("10000000")) >= 0) hang = "BAC";
                    else hang = "NONE";

                    String sqlUpdate = "UPDATE TaiKhoan SET tong_chi_tieu = ?, hang_thanh_vien = ? WHERE id = ?";
                    try (PreparedStatement psU = conn.prepareStatement(sqlUpdate)) {
                        psU.setBigDecimal(1, total);
                        psU.setString(2, hang);
                        psU.setInt(3, userId);
                        psU.executeUpdate();
                    }
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public User getUserById(int id) {
        String sql = "SELECT t.* FROM TaiKhoan t WHERE t.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setHoTen(rs.getString("ho_ten"));
                    user.setEmail(rs.getString("email"));
                    user.setSoDienThoai(rs.getString("so_dien_thoai"));
                    user.setDiaChi(rs.getString("dia_chi"));
                    user.setVaiTro(rs.getString("vai_tro"));
                    user.setPhongBan(rs.getString("phong_ban"));
                    user.setTrangThai(rs.getString("trang_thai"));
                    user.setHangThanhVien(rs.getString("hang_thanh_vien"));
                    user.setTongChiTieu(rs.getBigDecimal("tong_chi_tieu"));
                    user.setNgayTao(rs.getTimestamp("ngay_tao"));
                    user.setGioiTinh(rs.getString("gioi_tinh"));
                    user.setNgaySinh(rs.getDate("ngay_sinh"));
                    user.setAvatar(rs.getString("avatar"));
                    user.setCccd(rs.getString("cccd"));
                    
                    return user;
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean updateRole(int userId, String role, String phongBan) {
        String sql = "UPDATE TaiKhoan SET vai_tro = ?, phong_ban = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, role);
            if (phongBan == null || phongBan.trim().isEmpty() || phongBan.equals("NULL")) {
                ps.setNull(2, java.sql.Types.VARCHAR);
            } else {
                ps.setString(2, phongBan);
            }
            ps.setInt(3, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean toggleStatus(int userId) {
        String sql = "UPDATE TaiKhoan SET trang_thai = IF(trang_thai = 'HOAT_DONG', 'KHOA', 'HOAT_DONG') WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean lockUser(int userId) {
        String sql = "UPDATE TaiKhoan SET trang_thai = 'KHOA' WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean updateTier(int userId, String tier) {
        String sql = "UPDATE TaiKhoan SET hang_thanh_vien = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, tier);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean updateProfile(User user) {
        String sql = "UPDATE TaiKhoan SET ho_ten = ?, so_dien_thoai = ?, dia_chi = ?, gioi_tinh = ?, ngay_sinh = ?, avatar = ?, cccd = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getHoTen());
            ps.setString(2, user.getSoDienThoai());
            ps.setString(3, user.getDiaChi());
            ps.setString(4, user.getGioiTinh());
            ps.setDate(5, user.getNgaySinh());
            ps.setString(6, user.getAvatar());
            ps.setString(7, user.getCccd());
            ps.setInt(8, user.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean deleteUser(int userId) {
        String sql = "DELETE FROM TaiKhoan WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
}
