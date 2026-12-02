package com.tourbooking.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tourbooking.model.Tour;
import com.tourbooking.model.TourSchedule;
import com.tourbooking.util.DBConnection;
import java.sql.Statement;

public class TourDAO {

    public TourDAO() {
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            try { stmt.executeUpdate("ALTER TABLE Tour ADD COLUMN phuong_tien VARCHAR(255)"); } catch (SQLException e) {}
            try { stmt.executeUpdate("ALTER TABLE Tour ADD COLUMN hang_sao_khach_san INT DEFAULT 0"); } catch (SQLException e) {}
            try { stmt.executeUpdate("ALTER TABLE Tour ADD COLUMN loai_tour VARCHAR(100)"); } catch (SQLException e) {}
            try { stmt.executeUpdate("ALTER TABLE Tour ADD COLUMN hien_thi_hero TINYINT(1) DEFAULT 0"); } catch (SQLException e) {}
            try { stmt.executeUpdate("ALTER TABLE Tour ADD COLUMN noi_bat TINYINT(1) DEFAULT 0"); } catch (SQLException e) {}
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Tour> getAllActiveTours() {
        List<Tour> tours = new ArrayList<>();
        String sql = "SELECT * FROM Tour WHERE trang_thai = 'MO_BAN' ORDER BY gia_tour ASC, ngay_khoi_hanh ASC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Tour tour = mapResultSetToTour(rs);
                tours.add(tour);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        populateSchedulesForTours(tours, true);
        return tours;
    }

    public List<Tour> getFeaturedTours(int limit) {
        List<Tour> tours = new ArrayList<>();
        // Ưu tiên tour có noi_bat = 1, fallback lấy tour mới nhất
        String sql = "SELECT t1.* FROM Tour t1 INNER JOIN (SELECT MIN(id) as id FROM Tour WHERE trang_thai = 'MO_BAN' GROUP BY ma_tour) t2 ON t1.id = t2.id ORDER BY t1.noi_bat DESC, t1.ngay_tao DESC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) { tours.add(mapResultSetToTour(rs)); }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        populateSchedulesForTours(tours, true);
        return tours;
    }

    public List<Tour> searchAdminTours(String keyword, String status, String fromDate, String toDate, com.tourbooking.model.User currentUser) {
        List<Tour> tours = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM Tour WHERE 1=1");
        List<Object> params = new ArrayList<>();
        
        if (currentUser != null) {
            String role = currentUser.getVaiTro();
            if ("NHAN_VIEN".equals(role)) {
                sql.append(" AND nguoi_tao_id = ?");
                params.add(currentUser.getId());
            } else if ("TRUONG_PHONG".equals(role)) {
                sql.append(" AND nguoi_tao_id IN (SELECT id FROM TaiKhoan WHERE phong_ban = ?)");
                params.add(currentUser.getPhongBan() != null ? currentUser.getPhongBan() : "NONE");
            }
        }

        
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (ten_tour LIKE ? OR ma_tour LIKE ?)");
            String searchPattern = "%" + keyword.trim() + "%";
            params.add(searchPattern);
            params.add(searchPattern);
        }
        
        if (status != null && !status.trim().isEmpty()) {
            sql.append(" AND trang_thai = ?");
            params.add(status);
        }
        
        if (fromDate != null && !fromDate.trim().isEmpty()) {
            sql.append(" AND DATE(ngay_khoi_hanh) >= ?");
            params.add(fromDate);
        }
        
        if (toDate != null && !toDate.trim().isEmpty()) {
            sql.append(" AND DATE(ngay_khoi_hanh) <= ?");
            params.add(toDate);
        }
        
        sql.append(" ORDER BY id DESC");
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    tours.add(mapResultSetToTour(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        populateSchedulesForTours(tours, false);
        return tours;
    }

    public List<Tour> getHeroTours() {
        List<Tour> tours = new ArrayList<>();
        String sql = "SELECT t1.* FROM Tour t1 INNER JOIN (SELECT MIN(id) as id FROM Tour WHERE trang_thai = 'MO_BAN' AND hien_thi_hero = 1 GROUP BY ma_tour) t2 ON t1.id = t2.id ORDER BY t1.thu_tu_hero ASC, t1.ngay_tao DESC LIMIT 6";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) { tours.add(mapResultSetToTour(rs)); }
        } catch (SQLException e) { e.printStackTrace(); }
        populateSchedulesForTours(tours, true);
        return tours;
    }

    public List<Tour> searchActiveTours(String keyword, String thoiGian, String diemKhoiHanh) {
        List<Tour> tours = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM Tour WHERE trang_thai = 'MO_BAN'");
        
        List<Object> params = new ArrayList<>();
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (ten_tour LIKE ? OR diem_den LIKE ?)");
            String searchPattern = "%" + keyword.trim() + "%";
            params.add(searchPattern);
            params.add(searchPattern);
        }
        
        if (thoiGian != null && !thoiGian.trim().isEmpty()) {
            switch (thoiGian) {
                case "duoi3":
                    sql.append(" AND so_ngay < 3");
                    break;
                case "3n2d":
                    sql.append(" AND so_ngay = 3");
                    break;
                case "4n3d":
                    sql.append(" AND so_ngay = 4");
                    break;
                case "5n4d":
                    sql.append(" AND so_ngay = 5");
                    break;
                case "6n5d":
                    sql.append(" AND so_ngay = 6");
                    break;
                case "7n6d":
                    sql.append(" AND so_ngay = 7");
                    break;
                case "hon7":
                    sql.append(" AND so_ngay > 7");
                    break;
            }
        }
        
        if (diemKhoiHanh != null && !diemKhoiHanh.trim().isEmpty() && !diemKhoiHanh.equals("Tất cả")) {
            sql.append(" AND diem_khoi_hanh LIKE ?");
            params.add("%" + diemKhoiHanh.trim() + "%");
        }
        
        sql.append(" ORDER BY gia_tour ASC, ngay_khoi_hanh ASC");
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Tour tour = mapResultSetToTour(rs);
                    tours.add(tour);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        populateSchedulesForTours(tours, true);
        return tours;
    }

    public Tour getTourById(int id) {
        Tour tour = null;
        String sql = "SELECT * FROM Tour WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    tour = mapResultSetToTour(rs);
                }
            }
            if (tour != null) {
                String sqlSch = "SELECT id, ngay_khoi_hanh, so_cho_con_lai, trang_thai FROM Tour WHERE ma_tour = ? AND trang_thai IN ('MO_BAN', 'DA_DONG') ORDER BY ngay_khoi_hanh ASC";
                try (PreparedStatement ps2 = conn.prepareStatement(sqlSch)) {
                    ps2.setString(1, tour.getMaTour());
                    try (ResultSet rs2 = ps2.executeQuery()) {
                        List<TourSchedule> schedules = new ArrayList<>();
                        while (rs2.next()) {
                            TourSchedule ts = new TourSchedule();
                            ts.setId(rs2.getInt("id"));
                            ts.setTourId(rs2.getInt("id")); // Lấy ID của tour clone
                            ts.setNgayKhoiHanh(rs2.getDate("ngay_khoi_hanh"));
                            ts.setSoChoConLai(rs2.getInt("so_cho_con_lai"));
                            ts.setTrangThai(rs2.getString("trang_thai"));
                            schedules.add(ts);
                        }
                        tour.setLichKhoiHanhs(schedules);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tour;
    }

    public List<Tour> getAllTours() {
        List<Tour> tours = new ArrayList<>();
        String sql = "SELECT * FROM Tour ORDER BY ngay_khoi_hanh DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                tours.add(mapResultSetToTour(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tours;
    }

    public boolean addTour(Tour tour) {
        String sql = "INSERT INTO Tour (ma_tour, ten_tour, diem_den, mo_ta, gia_tour, so_ngay, tong_so_cho, so_cho_con_lai, ngay_khoi_hanh, hinh_anh, dich_vu_bao_gom, dich_vu_khong_bao_gom, phu_thu, chinh_sach_huy, thu_vien_media, phuong_tien, hang_sao_khach_san, loai_tour, hien_thi_hero, thu_tu_hero, noi_bat, diem_khoi_hanh, dia_diem_tap_trung, thong_tin_khach_san, cb_di_ma, cb_di_gio_di, cb_di_gio_den, cb_ve_ma, cb_ve_gio_di, cb_ve_gio_den, gia_tre_em, gia_em_be, phu_thu_phong_don, gia_giam, nguoi_tao_id, so_dem, han_chot_dat_ve, chinh_sach_tre_em, lich_trinh_tom_tat, trang_thai) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, java.sql.Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, tour.getMaTour());
            ps.setString(2, tour.getTenTour());
            ps.setString(3, tour.getDiemDen());
            ps.setString(4, tour.getMoTa());
            ps.setBigDecimal(5, tour.getGiaTour());
            ps.setInt(6, tour.getSoNgay());
            ps.setInt(7, tour.getTongSoCho());
            ps.setInt(8, tour.getTongSoCho());
            ps.setDate(9, tour.getNgayKhoiHanh());
            ps.setString(10, tour.getHinhAnh());
            ps.setString(11, tour.getDichVuBaoGom());
            ps.setString(12, tour.getDichVuKhongBaoGom());
            ps.setString(13, tour.getPhuThu());
            ps.setString(14, tour.getChinhSachHuy());
            ps.setString(15, tour.getThuVienMedia());
            ps.setString(16, tour.getPhuongTien());
            ps.setInt(17, tour.getHangSaoKhachSan());
            ps.setString(18, tour.getLoaiTour());
            ps.setBoolean(19, tour.isHienThiHero());
            ps.setInt(20, tour.getThuTuHero());
            ps.setBoolean(21, tour.isNoiBat());
            ps.setString(22, tour.getDiemKhoiHanh());
            ps.setString(23, tour.getDiaDiemTapTrung());
            ps.setString(24, tour.getThongTinKhachSan());
            ps.setString(25, tour.getCbDiMa());
            ps.setString(26, tour.getCbDiGioDi());
            ps.setString(27, tour.getCbDiGioDen());
            ps.setString(28, tour.getCbVeMa());
            ps.setString(29, tour.getCbVeGioDi());
            ps.setString(30, tour.getCbVeGioDen());
            ps.setBigDecimal(31, tour.getGiaTreEm() != null ? tour.getGiaTreEm() : java.math.BigDecimal.ZERO);
            ps.setBigDecimal(32, tour.getGiaEmBe() != null ? tour.getGiaEmBe() : java.math.BigDecimal.ZERO);
            ps.setBigDecimal(33, tour.getPhuThuPhongDon() != null ? tour.getPhuThuPhongDon() : java.math.BigDecimal.ZERO);
            ps.setBigDecimal(34, tour.getGiaGiam());
            if (tour.getNguoiTaoId() != null) {
                ps.setInt(35, tour.getNguoiTaoId());
            } else {
                ps.setNull(35, java.sql.Types.INTEGER);
            }
            ps.setInt(36, tour.getSoDem());
            ps.setTimestamp(37, tour.getHanChotDatVe());
            ps.setString(38, tour.getChinhSachTreEm());
            ps.setString(39, tour.getLichTrinhTomTat());
            ps.setString(40, tour.getTrangThai() != null ? tour.getTrangThai() : "NHAP");
            int affectedRows = ps.executeUpdate();
            if (affectedRows > 0) {
                try (java.sql.ResultSet generatedKeys = ps.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        tour.setId(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
            return false;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean updateTour(Tour tour) {
        String sql = "UPDATE Tour SET ten_tour=?, diem_den=?, mo_ta=?, gia_tour=?, so_ngay=?, ngay_khoi_hanh=?, trang_thai=?, dich_vu_bao_gom=?, dich_vu_khong_bao_gom=?, phu_thu=?, chinh_sach_huy=?, thu_vien_media=?, phuong_tien=?, hang_sao_khach_san=?, loai_tour=?, hien_thi_hero=?, thu_tu_hero=?, noi_bat=?, diem_khoi_hanh=?, dia_diem_tap_trung=?, thong_tin_khach_san=?, cb_di_ma=?, cb_di_gio_di=?, cb_di_gio_den=?, cb_ve_ma=?, cb_ve_gio_di=?, cb_ve_gio_den=?, gia_tre_em=?, gia_em_be=?, phu_thu_phong_don=?, hinh_anh=?, gia_giam=?, nguoi_tao_id=?, so_dem=?, han_chot_dat_ve=?, chinh_sach_tre_em=?, lich_trinh_tom_tat=?, ma_tour=?, tong_so_cho=?, so_cho_con_lai=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, tour.getTenTour());
            ps.setString(2, tour.getDiemDen());
            ps.setString(3, tour.getMoTa());
            ps.setBigDecimal(4, tour.getGiaTour());
            ps.setInt(5, tour.getSoNgay());
            ps.setDate(6, tour.getNgayKhoiHanh());
            ps.setString(7, tour.getTrangThai());
            ps.setString(8, tour.getDichVuBaoGom());
            ps.setString(9, tour.getDichVuKhongBaoGom());
            ps.setString(10, tour.getPhuThu());
            ps.setString(11, tour.getChinhSachHuy());
            ps.setString(12, tour.getThuVienMedia());
            ps.setString(13, tour.getPhuongTien());
            ps.setInt(14, tour.getHangSaoKhachSan());
            ps.setString(15, tour.getLoaiTour());
            ps.setBoolean(16, tour.isHienThiHero());
            ps.setInt(17, tour.getThuTuHero());
            ps.setBoolean(18, tour.isNoiBat());
            ps.setString(19, tour.getDiemKhoiHanh());
            ps.setString(20, tour.getDiaDiemTapTrung());
            ps.setString(21, tour.getThongTinKhachSan());
            ps.setString(22, tour.getCbDiMa());
            ps.setString(23, tour.getCbDiGioDi());
            ps.setString(24, tour.getCbDiGioDen());
            ps.setString(25, tour.getCbVeMa());
            ps.setString(26, tour.getCbVeGioDi());
            ps.setString(27, tour.getCbVeGioDen());
            ps.setBigDecimal(28, tour.getGiaTreEm() != null ? tour.getGiaTreEm() : java.math.BigDecimal.ZERO);
            ps.setBigDecimal(29, tour.getGiaEmBe() != null ? tour.getGiaEmBe() : java.math.BigDecimal.ZERO);
            ps.setBigDecimal(30, tour.getPhuThuPhongDon() != null ? tour.getPhuThuPhongDon() : java.math.BigDecimal.ZERO);
            ps.setString(31, tour.getHinhAnh());
            ps.setBigDecimal(32, tour.getGiaGiam());
            if (tour.getNguoiTaoId() != null) {
                ps.setInt(33, tour.getNguoiTaoId());
            } else {
                ps.setNull(33, java.sql.Types.INTEGER);
            }
            ps.setInt(34, tour.getSoDem());
            ps.setTimestamp(35, tour.getHanChotDatVe());
            ps.setString(36, tour.getChinhSachTreEm());
            ps.setString(37, tour.getLichTrinhTomTat());
            ps.setString(38, tour.getMaTour());
            ps.setInt(39, tour.getTongSoCho());
            ps.setInt(40, tour.getSoChoConLai());
            ps.setInt(41, tour.getId());
            boolean success = ps.executeUpdate() > 0;
            if (success && tour.getMaTour() != null) {
                // Đồng bộ hinh_anh, thu_vien_media, hien_thi_hero, thu_tu_hero, noi_bat cho tất cả các bản ghi có cùng ma_tour
                String syncSql = "UPDATE Tour SET hinh_anh=?, thu_vien_media=?, hien_thi_hero=?, thu_tu_hero=?, noi_bat=? WHERE ma_tour=? AND id != ?";
                try (PreparedStatement psSync = conn.prepareStatement(syncSql)) {
                    psSync.setString(1, tour.getHinhAnh());
                    psSync.setString(2, tour.getThuVienMedia());
                    psSync.setBoolean(3, tour.isHienThiHero());
                    psSync.setInt(4, tour.getThuTuHero());
                    psSync.setBoolean(5, tour.isNoiBat());
                    psSync.setString(6, tour.getMaTour());
                    psSync.setInt(7, tour.getId());
                    psSync.executeUpdate();
                }
            }
            return success;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean deleteTour(int id) {
        String sql = "UPDATE Tour SET trang_thai = 'DA_DONG' WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private Tour mapResultSetToTour(ResultSet rs) throws SQLException {
        Tour tour = new Tour();
        tour.setId(rs.getInt("id"));
        tour.setMaTour(rs.getString("ma_tour"));
        tour.setTenTour(rs.getString("ten_tour"));
        tour.setDiemDen(rs.getString("diem_den"));
        tour.setMoTa(rs.getString("mo_ta"));
        tour.setGiaTour(rs.getBigDecimal("gia_tour"));
        tour.setSoNgay(rs.getInt("so_ngay"));
        tour.setTongSoCho(rs.getInt("tong_so_cho"));
        tour.setSoChoConLai(rs.getInt("so_cho_con_lai"));
        tour.setNgayKhoiHanh(rs.getDate("ngay_khoi_hanh"));
        tour.setHinhAnh(rs.getString("hinh_anh"));
        tour.setDichVuBaoGom(rs.getString("dich_vu_bao_gom"));
        tour.setDichVuKhongBaoGom(rs.getString("dich_vu_khong_bao_gom"));
        tour.setPhuThu(rs.getString("phu_thu"));
        tour.setChinhSachHuy(rs.getString("chinh_sach_huy"));
        tour.setThuVienMedia(rs.getString("thu_vien_media"));
        tour.setTrangThai(rs.getString("trang_thai"));
        tour.setNgayTao(rs.getTimestamp("ngay_tao"));
        tour.setPhuongTien(rs.getString("phuong_tien"));
        tour.setHangSaoKhachSan(rs.getInt("hang_sao_khach_san"));
        tour.setLoaiTour(rs.getString("loai_tour"));
        try { tour.setHienThiHero(rs.getBoolean("hien_thi_hero")); } catch (SQLException e) {}
        try { tour.setThuTuHero(rs.getInt("thu_tu_hero")); } catch (SQLException e) {}
        try { tour.setNoiBat(rs.getBoolean("noi_bat")); } catch (SQLException e) {}
        try { 
            int nguoiTaoId = rs.getInt("nguoi_tao_id");
            if (!rs.wasNull()) {
                tour.setNguoiTaoId(nguoiTaoId);
            } else {
                tour.setNguoiTaoId(null);
            }
        } catch (SQLException e) {}
        try {
            tour.setDiemKhoiHanh(rs.getString("diem_khoi_hanh"));
            tour.setDiaDiemTapTrung(rs.getString("dia_diem_tap_trung"));
            tour.setThongTinKhachSan(rs.getString("thong_tin_khach_san"));
            tour.setCbDiMa(rs.getString("cb_di_ma"));
            tour.setCbDiGioDi(rs.getString("cb_di_gio_di"));
            tour.setCbDiGioDen(rs.getString("cb_di_gio_den"));
            tour.setCbVeMa(rs.getString("cb_ve_ma"));
            tour.setCbVeGioDi(rs.getString("cb_ve_gio_di"));
            tour.setCbVeGioDen(rs.getString("cb_ve_gio_den"));
            tour.setGiaTreEm(rs.getBigDecimal("gia_tre_em"));
            tour.setGiaEmBe(rs.getBigDecimal("gia_em_be"));
            tour.setPhuThuPhongDon(rs.getBigDecimal("phu_thu_phong_don"));
            tour.setGiaGiam(rs.getBigDecimal("gia_giam"));
            tour.setSoDem(rs.getInt("so_dem"));
            tour.setHanChotDatVe(rs.getTimestamp("han_chot_dat_ve"));
            tour.setChinhSachTreEm(rs.getString("chinh_sach_tre_em"));
            tour.setLichTrinhTomTat(rs.getString("lich_trinh_tom_tat"));
        } catch (SQLException e) {
            // Backward compatibility if columns don't exist yet
        }
        return tour;
    }

    private void populateSchedulesForTours(List<Tour> tours, boolean deduplicate) {
        if (tours == null || tours.isEmpty()) return;
        
        java.util.Set<String> seenCodes = new java.util.HashSet<>();
        List<Tour> uniqueTours = new ArrayList<>();
        
        // Nhóm các tour theo ma_tour để gộp chung ngày khởi hành
        try (Connection conn = DBConnection.getConnection()) {
            for (Tour t : tours) {
                if (seenCodes.contains(t.getMaTour())) continue;
                
                // Lấy tất cả các tour (kể cả chính nó) có cùng mã tour và đang mở bán
                String sql = "SELECT id, ngay_khoi_hanh, so_cho_con_lai, trang_thai FROM Tour WHERE ma_tour = ? AND trang_thai IN ('MO_BAN', 'DA_DONG') ORDER BY ngay_khoi_hanh ASC";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, t.getMaTour());
                    try (ResultSet rs = ps.executeQuery()) {
                        List<TourSchedule> schedules = new ArrayList<>();
                        while (rs.next()) {
                            TourSchedule s = new TourSchedule();
                            s.setTourId(rs.getInt("id"));
                            s.setNgayKhoiHanh(rs.getDate("ngay_khoi_hanh"));
                            s.setSoChoConLai(rs.getInt("so_cho_con_lai"));
                            s.setTrangThai(rs.getString("trang_thai"));
                            schedules.add(s);
                        }
                        t.setLichKhoiHanhs(schedules);
                    }
                }
                seenCodes.add(t.getMaTour());
                uniqueTours.add(t);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        if (deduplicate) {
            tours.clear();
            tours.addAll(uniqueTours);
        }
    }

    public List<String> getPopularDestinations(int limit) {
        List<String> dests = new ArrayList<>();
        String sql = "SELECT diem_den FROM Tour WHERE trang_thai = 'MO_BAN' AND diem_den IS NOT NULL AND diem_den != '' GROUP BY diem_den ORDER BY COUNT(id) DESC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    dests.add(rs.getString("diem_den"));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return dests;
    }

    public List<Tour> getTopDestinationsWithImages(int limit) {
        List<Tour> list = new ArrayList<>();
        String sql = "SELECT diem_den, MAX(hinh_anh) as hinh_anh FROM Tour WHERE trang_thai = 'MO_BAN' AND hinh_anh IS NOT NULL AND hinh_anh != '' GROUP BY diem_den ORDER BY COUNT(id) DESC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Tour t = new Tour();
                    t.setDiemDen(rs.getString("diem_den"));
                    t.setHinhAnh(rs.getString("hinh_anh"));
                    list.add(t);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
}
