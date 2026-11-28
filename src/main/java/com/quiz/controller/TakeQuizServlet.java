package com.quiz.controller;

import com.quiz.dao.QuestionDAO;
import com.quiz.dao.QuizDAO;
import com.quiz.model.Question;
import com.quiz.model.Quiz;
import com.quiz.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/student/take-quiz")
public class TakeQuizServlet extends HttpServlet {

    private final QuizDAO quizDAO         = new QuizDAO();
    private final QuestionDAO questionDAO = new QuestionDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("student") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String quizIdParam = req.getParameter("quizId");
        if (quizIdParam == null) {
            resp.sendRedirect(req.getContextPath() + "/student/dashboard");
            return;
        }

        int quizId = Integer.parseInt(quizIdParam);
        Quiz quiz = quizDAO.getQuizById(quizId);
        List<Question> questions = questionDAO.getQuestionsByQuizId(quizId);

        if (quiz == null || questions.isEmpty()) {
            req.setAttribute("error", "Quiz not found or has no questions.");
            req.getRequestDispatcher("/jsp/student/dashboard.jsp").forward(req, resp);
            return;
        }

        // Store quiz start time and time limit in session for server-side enforcement
        session.setAttribute("quizStartTime", System.currentTimeMillis());
        session.setAttribute("quizTimeLimitMs", (long) quiz.getTimeLimitMinutes() * 60 * 1000);
        session.setAttribute("activeQuizId", quizId);

        req.setAttribute("quiz", quiz);
        req.setAttribute("questions", questions);
        req.getRequestDispatcher("/jsp/student/take-quiz.jsp").forward(req, resp);
    }
}
