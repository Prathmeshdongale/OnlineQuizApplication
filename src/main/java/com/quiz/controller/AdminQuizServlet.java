package com.quiz.controller;

import com.quiz.dao.QuizDAO;
import com.quiz.model.Quiz;
import com.quiz.util.ValidationUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin/quiz")
public class AdminQuizServlet extends HttpServlet {

    private final QuizDAO quizDAO = new QuizDAO();

    private boolean isAdminLoggedIn(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        return s != null && s.getAttribute("admin") != null;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(req)) {
            resp.sendRedirect(req.getContextPath() + "/admin/login");
            return;
        }

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "add" -> req.getRequestDispatcher("/jsp/admin/quiz-form.jsp").forward(req, resp);
            case "edit" -> {
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("quiz", quizDAO.getQuizById(id));
                req.getRequestDispatcher("/jsp/admin/quiz-form.jsp").forward(req, resp);
            }
            case "delete" -> {
                int id = Integer.parseInt(req.getParameter("id"));
                quizDAO.deleteQuiz(id);
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            }
            default -> resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(req)) {
            resp.sendRedirect(req.getContextPath() + "/admin/login");
            return;
        }

        String action = req.getParameter("action");
        String title       = req.getParameter("title");
        String description = req.getParameter("description");
        String timeParam   = req.getParameter("timeLimitMinutes");

        if (ValidationUtil.isNullOrEmpty(title) || ValidationUtil.isNullOrEmpty(timeParam)) {
            req.setAttribute("error", "Title and time limit are required.");
            req.getRequestDispatcher("/jsp/admin/quiz-form.jsp").forward(req, resp);
            return;
        }

        int timeLimit;
        try {
            timeLimit = Integer.parseInt(timeParam);
            if (timeLimit < 1) throw new NumberFormatException();
        } catch (NumberFormatException e) {
            req.setAttribute("error", "Time limit must be a positive integer.");
            req.getRequestDispatcher("/jsp/admin/quiz-form.jsp").forward(req, resp);
            return;
        }

        Quiz quiz = new Quiz();
        quiz.setTitle(ValidationUtil.sanitize(title));
        quiz.setDescription(description != null ? ValidationUtil.sanitize(description) : "");
        quiz.setTimeLimitMinutes(timeLimit);

        if ("add".equals(action)) {
            quizDAO.addQuiz(quiz);
        } else if ("edit".equals(action)) {
            quiz.setId(Integer.parseInt(req.getParameter("quizId")));
            quizDAO.updateQuiz(quiz);
        }

        resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
    }
}
