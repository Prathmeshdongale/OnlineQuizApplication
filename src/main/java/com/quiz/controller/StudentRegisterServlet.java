package com.quiz.controller;

import com.quiz.dao.StudentDAO;
import com.quiz.model.Student;
import com.quiz.util.PasswordUtil;
import com.quiz.util.ValidationUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class StudentRegisterServlet extends HttpServlet {

    private final StudentDAO studentDAO = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/jsp/student/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String fullName = req.getParameter("fullName");
        String email    = req.getParameter("email");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String confirm  = req.getParameter("confirmPassword");

        // Validate
        if (ValidationUtil.isNullOrEmpty(fullName) || ValidationUtil.isNullOrEmpty(email)
                || ValidationUtil.isNullOrEmpty(username) || ValidationUtil.isNullOrEmpty(password)) {
            req.setAttribute("error", "All fields are required.");
            req.getRequestDispatcher("/jsp/student/register.jsp").forward(req, resp);
            return;
        }
        if (!ValidationUtil.isValidEmail(email)) {
            req.setAttribute("error", "Invalid email address.");
            req.getRequestDispatcher("/jsp/student/register.jsp").forward(req, resp);
            return;
        }
        if (!ValidationUtil.isValidUsername(username)) {
            req.setAttribute("error", "Username must be 4-20 alphanumeric characters or underscores.");
            req.getRequestDispatcher("/jsp/student/register.jsp").forward(req, resp);
            return;
        }
        if (!ValidationUtil.isValidPassword(password)) {
            req.setAttribute("error", "Password must be at least 6 characters.");
            req.getRequestDispatcher("/jsp/student/register.jsp").forward(req, resp);
            return;
        }
        if (!password.equals(confirm)) {
            req.setAttribute("error", "Passwords do not match.");
            req.getRequestDispatcher("/jsp/student/register.jsp").forward(req, resp);
            return;
        }
        if (studentDAO.usernameExists(username)) {
            req.setAttribute("error", "Username already taken.");
            req.getRequestDispatcher("/jsp/student/register.jsp").forward(req, resp);
            return;
        }
        if (studentDAO.emailExists(email)) {
            req.setAttribute("error", "Email already registered.");
            req.getRequestDispatcher("/jsp/student/register.jsp").forward(req, resp);
            return;
        }

        Student student = new Student();
        student.setFullName(ValidationUtil.sanitize(fullName));
        student.setEmail(email.trim());
        student.setUsername(username.trim());
        student.setPasswordHash(PasswordUtil.hashPassword(password));

        if (studentDAO.registerStudent(student)) {
            resp.sendRedirect(req.getContextPath() + "/login?registered=true");
        } else {
            req.setAttribute("error", "Registration failed. Please try again.");
            req.getRequestDispatcher("/jsp/student/register.jsp").forward(req, resp);
        }
    }
}
