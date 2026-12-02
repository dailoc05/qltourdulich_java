package com.tourbooking.controller.api;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.tourbooking.dao.TourDAO;
import com.tourbooking.model.Tour;

@WebServlet("/api/booking/create")
public class BookingApiServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private TourDAO tourDAO = new TourDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        
        try {
            int tourId = Integer.parseInt(request.getParameter("tourId"));
            int soNguoiLon = Integer.parseInt(request.getParameter("soNguoiLon"));
            int soTreEm = request.getParameter("soTreEm") != null ? Integer.parseInt(request.getParameter("soTreEm")) : 0;
            int tongNguoi = soNguoiLon + soTreEm;
            
            Tour tour = tourDAO.getTourById(tourId);
            if (tour == null) {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.getWriter().write("{\"error\": \"Tour không tồn tại\"}");
                return;
            }
            
            if (tour.getSoChoConLai() == 0) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write("{\"error\": \"Tour đã hết chỗ trống\"}");
                return;
            }
            
            if (tongNguoi > tour.getSoChoConLai()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write("{\"error\": \"Chỉ còn tối đa " + tour.getSoChoConLai() + " chỗ trống\"}");
                return;
            }
            
            // Logic lưu booking thật sẽ nằm ở đây, nhưng để test Business Logic chống Overbooking thì ta tạm trả về thành công
            response.getWriter().write("{\"status\": \"success\", \"message\": \"Đủ điều kiện đặt tour\"}");
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"error\": \"Dữ liệu đầu vào không hợp lệ\"}");
        }
    }
}
