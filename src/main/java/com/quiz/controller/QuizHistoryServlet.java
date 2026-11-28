package com.quiz.controller;

import com.quiz.dao.QuizAttemptDAO;
import com.quiz.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/student/history")
public class QuizHistoryServlet extends HttpServlet {

    private final QuizAttemptDAO attemptDAO = new QuizAttemptDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("student") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Student student = (Student) session.getAttribute("student");
        req.setAttribute("attempts", attemptDAO.getAttemptsByStudentId(student.getId()));
        req.getRequestDispatcher("/jsp/student/history.jsp").forward(req, resp);
    }
}
