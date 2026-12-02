package com.tourbooking.controller.api;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.tourbooking.dao.UserDAO;
import com.tourbooking.model.User;

@WebServlet({"/api/login", "/api/user/profile", "/admin/api/dashboard"})
public class AuthApiServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String path = request.getServletPath();
        response.setContentType("application/json;charset=UTF-8");
        
        if ("/api/login".equals(path)) {
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            
            User user = userDAO.login(email, password);
            if (user != null) {
                if ("KHOA".equals(user.getTrangThai())) {
                    response.setStatus(HttpServletResponse.SC_FORBIDDEN);
                    response.getWriter().write("{\"error\": \"Tài khoản đã bị khóa\"}");
                    return;
                }
                
                request.getSession().setAttribute("user", user);
                response.getWriter().write("{\"status\": \"success\", \"role\": \"" + user.getVaiTro() + "\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                response.getWriter().write("{\"error\": \"Sai thông tin đăng nhập\"}");
            }
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String path = request.getServletPath();
        response.setContentType("application/json;charset=UTF-8");
        
        if ("/api/user/profile".equals(path)) {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("user") == null) {
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                response.getWriter().write("{\"error\": \"Vui lòng đăng nhập\"}");
                return;
            }
            User user = (User) session.getAttribute("user");
            response.getWriter().write("{\"status\": \"success\", \"email\": \"" + user.getEmail() + "\", \"name\": \"" + user.getHoTen() + "\"}");
        } 
        else if ("/admin/api/dashboard".equals(path)) {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("user") == null) {
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                response.getWriter().write("{\"error\": \"Vui lòng đăng nhập\"}");
                return;
            }
            User user = (User) session.getAttribute("user");
            if (!"ADMIN".equals(user.getVaiTro()) && !"SUPER_ADMIN".equals(user.getVaiTro())) {
                response.setStatus(HttpServletResponse.SC_FORBIDDEN);
                response.getWriter().write("{\"error\": \"Không đủ quyền truy cập\"}");
                return;
            }
            response.getWriter().write("{\"status\": \"success\", \"message\": \"Welcome to Admin Dashboard\"}");
        }
    }
}
