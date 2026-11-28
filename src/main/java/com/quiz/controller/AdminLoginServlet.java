package com.quiz.controller;

import com.quiz.dao.AdminDAO;
import com.quiz.model.Admin;
import com.quiz.util.PasswordUtil;
import com.quiz.util.ValidationUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {

    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("admin") != null) {
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            return;
        }
        req.getRequestDispatcher("/jsp/admin/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        if (ValidationUtil.isNullOrEmpty(username) || ValidationUtil.isNullOrEmpty(password)) {
            req.setAttribute("error", "Username and password are required.");
            req.getRequestDispatcher("/jsp/admin/login.jsp").forward(req, resp);
            return;
        }

        Admin admin = adminDAO.findByUsername(username.trim());
        if (admin == null || !PasswordUtil.checkPassword(password, admin.getPasswordHash())) {
            req.setAttribute("error", "Invalid admin credentials.");
            req.getRequestDispatcher("/jsp/admin/login.jsp").forward(req, resp);
            return;
        }

        HttpSession session = req.getSession(true);
        session.setAttribute("admin", admin);
        session.setMaxInactiveInterval(60 * 60);

        resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
    }
}
