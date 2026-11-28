package com.quiz.controller;

import com.quiz.dao.QuizAttemptDAO;
import com.quiz.model.AttemptDetail;
import com.quiz.model.QuizAttempt;
import com.quiz.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/student/result")
public class ResultServlet extends HttpServlet {

    private final QuizAttemptDAO attemptDAO = new QuizAttemptDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("student") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String attemptIdParam = req.getParameter("attemptId");
        if (attemptIdParam == null) {
            resp.sendRedirect(req.getContextPath() + "/student/dashboard");
            return;
        }

        int attemptId = Integer.parseInt(attemptIdParam);
        QuizAttempt attempt = attemptDAO.getAttemptById(attemptId);
        List<AttemptDetail> details = attemptDAO.getDetailsByAttemptId(attemptId);

        // Ensure the result belongs to this student
        Student student = (Student) session.getAttribute("student");
        if (attempt == null || attempt.getStudentId() != student.getId()) {
            resp.sendRedirect(req.getContextPath() + "/student/dashboard");
            return;
        }

        req.setAttribute("attempt", attempt);
        req.setAttribute("details", details);
        req.getRequestDispatcher("/jsp/student/result.jsp").forward(req, resp);
    }
}
