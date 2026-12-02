package com.tourbooking.controller.admin;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.tourbooking.dao.TourDAO;
import com.tourbooking.model.Tour;

import java.io.File;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;

import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.Part;

@WebServlet("/admin/tours")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
                 maxFileSize = 1024 * 1024 * 10,      // 10MB
                 maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class AdminTourServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private TourDAO tourDAO;

    @Override
    public void init() throws ServletException {
        tourDAO = new TourDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }
        
        com.tourbooking.model.User currentUser = (com.tourbooking.model.User) request.getSession().getAttribute("user");
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }
        
        switch (action) {
            case "new":
                if ("GIAM_DOC".equals(currentUser.getVaiTro())) { response.sendError(HttpServletResponse.SC_FORBIDDEN); return; }
                request.getRequestDispatcher("/admin/tour-form.jsp").forward(request, response);
                break;
            case "edit":
                if ("GIAM_DOC".equals(currentUser.getVaiTro())) { response.sendError(HttpServletResponse.SC_FORBIDDEN); return; }
                int id = Integer.parseInt(request.getParameter("id"));
                Tour tour = tourDAO.getTourById(id);
                // NHAN_VIEN only edit their own tour, TRUONG_PHONG only edit their department's tour
                if ("NHAN_VIEN".equals(currentUser.getVaiTro()) && (tour.getNguoiTaoId() == null || tour.getNguoiTaoId() != currentUser.getId())) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn chỉ có quyền sửa tour do mình tạo.");
                    return;
                }
                // (Optional: TRUONG_PHONG check can be done here by getting the creator's department)
                request.setAttribute("tour", tour);
                request.getRequestDispatcher("/admin/tour-form.jsp").forward(request, response);
                break;
            case "clone":
                int cloneId = Integer.parseInt(request.getParameter("id"));
                Tour tourToClone = tourDAO.getTourById(cloneId);
                if (tourToClone != null) {
                    tourToClone.setTenTour(tourToClone.getTenTour() + " (Bản sao)");
                    tourToClone.setTrangThai("NHAP"); // Đưa về bản nháp
                    tourToClone.setSoChoConLai(tourToClone.getTongSoCho());
                    tourToClone.setNguoiTaoId(currentUser.getId());
                    
                    if (tourDAO.addTour(tourToClone)) {
                        // Nhận lại ID của tour mới vừa được add
                        int newTourId = tourToClone.getId();
                        
                        // Nhân bản lịch trình
                        com.tourbooking.dao.ItineraryDAO itineraryDAO = new com.tourbooking.dao.ItineraryDAO();
                        java.util.List<com.tourbooking.model.Itinerary> itineraries = itineraryDAO.getItinerariesByTourId(cloneId);
                        for (com.tourbooking.model.Itinerary it : itineraries) {
                            it.setTourId(newTourId);
                            itineraryDAO.addItinerary(it);
                        }
                    }
                    
                    com.tourbooking.dao.AuditLogDAO.logActivity(currentUser.getId(), currentUser.getVaiTro(), "Nhân Bản Tour", "Nhân bản tour từ ID: " + cloneId, request.getRemoteAddr());
                    response.sendRedirect(request.getContextPath() + "/admin/tours?msg=cloned");
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/tours?msg=error");
                }
                break;
            case "delete":
                if ("GIAM_DOC".equals(currentUser.getVaiTro())) { response.sendError(HttpServletResponse.SC_FORBIDDEN); return; }
                int deleteId = Integer.parseInt(request.getParameter("id"));
                Tour tourDel = tourDAO.getTourById(deleteId);
                if ("NHAN_VIEN".equals(currentUser.getVaiTro()) && (tourDel.getNguoiTaoId() == null || tourDel.getNguoiTaoId() != currentUser.getId())) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn chỉ có quyền xóa tour do mình tạo.");
                    return;
                }
                tourDAO.deleteTour(deleteId);
                if (currentUser != null) {
                    com.tourbooking.dao.AuditLogDAO.logActivity(currentUser.getId(), currentUser.getVaiTro(), "Xóa Tour", "Ẩn/Xóa tour ID: " + deleteId, request.getRemoteAddr());
                }
                response.sendRedirect(request.getContextPath() + "/admin/tours?msg=deleted");
                break;
            default:
                String keyword = request.getParameter("keyword");
                String status = request.getParameter("status");
                String fromDate = request.getParameter("fromDate");
                String toDate = request.getParameter("toDate");
                
                List<Tour> tours = tourDAO.searchAdminTours(keyword, status, fromDate, toDate, currentUser);
                
                if ("export".equals(action)) {
                    exportToExcel(response, tours);
                    return;
                }
                
                request.setAttribute("tours", tours);
                request.setAttribute("keyword", keyword);
                request.setAttribute("status", status);
                request.setAttribute("fromDate", fromDate);
                request.setAttribute("toDate", toDate);
                request.getRequestDispatcher("/admin/tour-list.jsp").forward(request, response);
                break;
        }
    }
    
        private void exportToExcel(HttpServletResponse response, java.util.List<com.tourbooking.model.Tour> tours) throws java.io.IOException {
        response.setContentType("application/vnd.ms-excel; charset=UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=\"Tours.xls\"");
        java.io.OutputStream os = response.getOutputStream();
        os.write(239); os.write(187); os.write(191);
        try (java.io.PrintWriter writer = new java.io.PrintWriter(new java.io.OutputStreamWriter(os, "UTF-8"))) {
            writer.println("<html><head><meta charset=\"UTF-8\"></head><body><table border=\"1\">");
            writer.println("<tr><th>Mã Tour</th><th>Tên Tour</th><th>Loại Tour</th><th>Lịch trình</th><th>Giá (VNĐ)</th><th>Giảm giá (VNĐ)</th><th>Số chỗ</th><th>Đã đặt</th><th>Trạng thái</th></tr>");
            for (com.tourbooking.model.Tour t : tours) {
                writer.printf("<tr><td>%s</td><td>%s</td><td>%s</td><td>%s</td><td>%s</td><td>%s</td><td>%d</td><td>%d</td><td>%s</td></tr>\n", 
                    t.getMaTour(), 
                    t.getTenTour() != null ? t.getTenTour().replace("<", "&lt;") : "", 
                    t.getLoaiTour(), 
                    t.getSoNgay() + " Ngày", 
                    t.getGiaTour() != null ? t.getGiaTour().toString() : "0", 
                    t.getGiaGiam() != null ? t.getGiaGiam().toString() : "0", 
                    t.getTongSoCho(), 
                    t.getTongSoCho() - t.getSoChoConLai(),
                    "MO_BAN".equals(t.getTrangThai()) ? "Hoạt động" : "Tạm ngưng");
            }
            writer.println("</table></body></html>");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        com.tourbooking.model.User currentUser = (com.tourbooking.model.User) request.getSession().getAttribute("user");
        if (currentUser == null || "GIAM_DOC".equals(currentUser.getVaiTro())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        
        try {
            Tour tour = new Tour();
            boolean isUpdate = false;
            
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.trim().isEmpty()) {
                int tourId = Integer.parseInt(idStr);
                tour.setId(tourId);
                isUpdate = true;
                
                // Verify ownership for NHAN_VIEN
                if ("NHAN_VIEN".equals(currentUser.getVaiTro())) {
                    Tour existing = tourDAO.getTourById(tourId);
                    if (existing.getNguoiTaoId() == null || existing.getNguoiTaoId() != currentUser.getId()) {
                        response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn chỉ có quyền sửa tour do mình tạo.");
                        return;
                    }
                    tour.setNguoiTaoId(existing.getNguoiTaoId());
                } else {
                    Tour existing = tourDAO.getTourById(tourId);
                    if (existing != null) tour.setNguoiTaoId(existing.getNguoiTaoId());
                }
            } else {
                tour.setNguoiTaoId(currentUser.getId());
            }
            
            tour.setMaTour(request.getParameter("maTour"));
            tour.setTenTour(request.getParameter("tenTour"));
            tour.setDiemKhoiHanh(request.getParameter("diemKhoiHanh"));
            tour.setDiemDen(request.getParameter("diemDen"));
            tour.setDiaDiemTapTrung(request.getParameter("diaDiemTapTrung"));
            tour.setLoaiTour(request.getParameter("loaiTour"));
            tour.setPhuongTien(request.getParameter("phuongTien"));
            tour.setThongTinKhachSan(request.getParameter("thongTinKhachSan"));
            if (request.getParameter("hangSaoKhachSan") != null) {
                try { tour.setHangSaoKhachSan(Integer.parseInt(request.getParameter("hangSaoKhachSan"))); } catch(Exception e) {}
            }
            tour.setMoTa(request.getParameter("moTa"));
            
            tour.setDichVuBaoGom(request.getParameter("dichVuBaoGom"));
            tour.setDichVuKhongBaoGom(request.getParameter("dichVuKhongBaoGom"));
            tour.setPhuThu(request.getParameter("phuThu"));
            tour.setChinhSachHuy(request.getParameter("chinhSachHuy"));
            
            tour.setCbDiMa(request.getParameter("cbDiMa"));
            tour.setCbDiGioDi(request.getParameter("cbDiGioDi"));
            tour.setCbDiGioDen(request.getParameter("cbDiGioDen"));
            tour.setCbVeMa(request.getParameter("cbVeMa"));
            tour.setCbVeGioDi(request.getParameter("cbVeGioDi"));
            tour.setCbVeGioDen(request.getParameter("cbVeGioDen"));
            
            tour.setHienThiHero(request.getParameter("hienThiHero") != null);
            String thuTuHeroStr = request.getParameter("thuTuHero");
            if (thuTuHeroStr != null && !thuTuHeroStr.trim().isEmpty()) {
                tour.setThuTuHero(Integer.parseInt(thuTuHeroStr));
            } else {
                tour.setThuTuHero(0);
            }
            tour.setNoiBat(request.getParameter("noiBat") != null);
            
            String giaStr = request.getParameter("giaTour");
            if (giaStr != null && !giaStr.isEmpty()) tour.setGiaTour(new BigDecimal(giaStr));
            
            String giaGiamStr = request.getParameter("giaGiam");
            if (giaGiamStr != null && !giaGiamStr.isEmpty()) tour.setGiaGiam(new BigDecimal(giaGiamStr));
            else tour.setGiaGiam(BigDecimal.ZERO);
            
            String giaTreEmStr = request.getParameter("giaTreEm");
            if (giaTreEmStr != null && !giaTreEmStr.isEmpty()) tour.setGiaTreEm(new BigDecimal(giaTreEmStr));
            else tour.setGiaTreEm(BigDecimal.ZERO);
            
            String giaEmBeStr = request.getParameter("giaEmBe");
            if (giaEmBeStr != null && !giaEmBeStr.isEmpty()) tour.setGiaEmBe(new BigDecimal(giaEmBeStr));
            else tour.setGiaEmBe(BigDecimal.ZERO);
            
            String phuThuPhongDonStr = request.getParameter("phuThuPhongDon");
            if (phuThuPhongDonStr != null && !phuThuPhongDonStr.isEmpty()) tour.setPhuThuPhongDon(new BigDecimal(phuThuPhongDonStr));
            else tour.setPhuThuPhongDon(BigDecimal.ZERO);
            
            tour.setSoNgay(Integer.parseInt(request.getParameter("soNgay")));
            try { tour.setSoDem(Integer.parseInt(request.getParameter("soDem"))); } catch (Exception e) { tour.setSoDem(0); }
            
            if (request.getParameter("tongSoCho") != null && !request.getParameter("tongSoCho").isEmpty()) {
                tour.setTongSoCho(Integer.parseInt(request.getParameter("tongSoCho")));
            }
            tour.setNgayKhoiHanh(Date.valueOf(request.getParameter("ngayKhoiHanh")));
            
            String hanChotStr = request.getParameter("hanChotDatVe");
            if (hanChotStr != null && !hanChotStr.trim().isEmpty()) {
                if (hanChotStr.contains("T")) {
                    hanChotStr = hanChotStr.replace("T", " ") + ":00";
                }
                try { tour.setHanChotDatVe(java.sql.Timestamp.valueOf(hanChotStr)); } catch (IllegalArgumentException e) {}
            }
            tour.setChinhSachTreEm(request.getParameter("chinhSachTreEm"));
            tour.setLichTrinhTomTat(request.getParameter("lichTrinhTomTat"));
            
            String thuVienMediaParam = request.getParameter("thuVienMedia");
            if (thuVienMediaParam != null && !thuVienMediaParam.trim().isEmpty()) {
                tour.setThuVienMedia(thuVienMediaParam.trim());
            } else if (isUpdate) {
                // Giữ nguyên giá trị cũ nếu không có giá trị mới
                Tour oldTourMedia = tourDAO.getTourById(tour.getId());
                if (oldTourMedia != null) tour.setThuVienMedia(oldTourMedia.getThuVienMedia());
            }
            
            String requestedStatus = request.getParameter("trangThai") != null ? request.getParameter("trangThai") : "MO_BAN";
            if ("NHAN_VIEN".equals(currentUser.getVaiTro()) && !"DONG_BAN".equals(requestedStatus)) {
                requestedStatus = "CHO_DUYET";
            }
            tour.setTrangThai(requestedStatus);
            
            // Xử lý upload ảnh (Fallback nếu không dùng AJAX)
            Part filePart = null;
            if (request.getContentType() != null && request.getContentType().toLowerCase().startsWith("multipart/")) {
                try {
                    filePart = request.getPart("hinhAnhFile");
                } catch (Exception e) {} // Ignore part error
            }
            if (filePart != null && filePart.getSize() > 0 && filePart.getSubmittedFileName() != null && !filePart.getSubmittedFileName().trim().isEmpty()) {
                String originalName = java.nio.file.Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String ext = originalName.contains(".") ? originalName.substring(originalName.lastIndexOf(".")) : "";
                String baseName = originalName.contains(".") ? originalName.substring(0, originalName.lastIndexOf(".")) : originalName;
                String fileName = baseName + "_" + System.currentTimeMillis() + ext;
                
                String uploadPath = getServletContext().getRealPath("/assets/images");
                if (uploadPath == null) {
                    uploadPath = getServletContext().getRealPath("/") + "assets" + File.separator + "images";
                }
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();
                
                String workspacePath = "D:\\eclipse-workspace\\BTL_QuanLyTourDuLich\\src\\main\\webapp\\assets\\images";
                File workspaceDir = new File(workspacePath);
                if (!workspaceDir.exists()) workspaceDir.mkdirs();
                
                String filePath = uploadPath + File.separator + fileName;
                String workspaceFilePath = workspacePath + File.separator + fileName;
                
                try (InputStream input = filePart.getInputStream()) {
                    Files.copy(input, new File(filePath).toPath(), StandardCopyOption.REPLACE_EXISTING);
                    Files.copy(new File(filePath).toPath(), new File(workspaceFilePath).toPath(), StandardCopyOption.REPLACE_EXISTING);
                } catch (Exception e) {
                    e.printStackTrace();
                }
                tour.setHinhAnh(fileName);
            } else {
                String hinhAnhText = request.getParameter("hinhAnh");
                if (hinhAnhText != null && !hinhAnhText.trim().isEmpty()) {
                    tour.setHinhAnh(hinhAnhText);
                } else if (isUpdate) {
                    Tour oldTour = tourDAO.getTourById(tour.getId());
                    tour.setHinhAnh(oldTour.getHinhAnh());
                } else {
                    tour.setHinhAnh("default-tour.jpg");
                }
            }
            
            // Tự động đặt ảnh đại diện lên đầu gallery
            String finalHinhAnh = tour.getHinhAnh();
            if (finalHinhAnh != null && !finalHinhAnh.trim().isEmpty()) {
                String gallery = tour.getThuVienMedia();
                java.util.List<String> galleryList = new java.util.ArrayList<>();
                if (gallery != null && !gallery.trim().isEmpty()) {
                    for (String s : gallery.split(",")) {
                        String trimmed = s.trim();
                        if (!trimmed.isEmpty() && !trimmed.equals(finalHinhAnh)) {
                            galleryList.add(trimmed);
                        }
                    }
                }
                // Đặt ảnh đại diện lên đầu
                galleryList.add(0, finalHinhAnh);
                tour.setThuVienMedia(String.join(", ", galleryList));
            }
            
            if (isUpdate) {
                Tour oldTourState = tourDAO.getTourById(tour.getId());
                if (oldTourState != null) {
                    int diff = tour.getTongSoCho() - oldTourState.getTongSoCho();
                    int newSoChoConLai = oldTourState.getSoChoConLai() + diff;
                    tour.setSoChoConLai(newSoChoConLai >= 0 ? newSoChoConLai : 0);
                }
                tourDAO.updateTour(tour);
                com.tourbooking.dao.AuditLogDAO.logActivity(currentUser.getId(), currentUser.getVaiTro(), "Cập Nhật Tour", "Cập nhật tour ID: " + tour.getId(), request.getRemoteAddr());
                
                // Sinh thưởng nếu tour hoàn thành (Đã gỡ bỏ tính năng HRM/Khen thưởng)
                // if ("HOAN_THANH".equals(tour.getTrangThai())) { ... }
            } else {
                tourDAO.addTour(tour);
                com.tourbooking.dao.AuditLogDAO.logActivity(currentUser.getId(), currentUser.getVaiTro(), "Thêm Tour", "Thêm tour mới: " + tour.getMaTour(), request.getRemoteAddr());
            }
            
            response.sendRedirect(request.getContextPath() + "/admin/tours?msg=success");
        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/plain");
            e.printStackTrace(response.getWriter());
        }
    }
}