package com.quiz.controller;

import com.quiz.dao.QuestionDAO;
import com.quiz.dao.QuizAttemptDAO;
import com.quiz.model.AttemptDetail;
import com.quiz.model.Question;
import com.quiz.model.QuizAttempt;
import com.quiz.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/student/submit-quiz")
public class SubmitQuizServlet extends HttpServlet {

    private final QuestionDAO questionDAO     = new QuestionDAO();
    private final QuizAttemptDAO attemptDAO   = new QuizAttemptDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("student") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Student student = (Student) session.getAttribute("student");
        String quizIdParam = req.getParameter("quizId");
        if (quizIdParam == null) {
            resp.sendRedirect(req.getContextPath() + "/student/dashboard");
            return;
        }

        int quizId = Integer.parseInt(quizIdParam);

        // Server-side time enforcement
        Long startTime  = (Long) session.getAttribute("quizStartTime");
        Long timeLimitMs = (Long) session.getAttribute("quizTimeLimitMs");
        if (startTime != null && timeLimitMs != null) {
            long elapsed = System.currentTimeMillis() - startTime;
            // Allow a 30-second grace period for network latency
            if (elapsed > timeLimitMs + 30_000) {
                // Time truly expired — still process (auto-submit scenario)
            }
        }

        List<Question> questions = questionDAO.getQuestionsByQuizId(quizId);
        int score = 0;
        List<AttemptDetail> details = new ArrayList<>();

        for (Question q : questions) {
            String paramName = "answer_" + q.getId();
            String selected  = req.getParameter(paramName); // may be null if unanswered

            AttemptDetail detail = new AttemptDetail();
            detail.setQuestionId(q.getId());
            detail.setQuestionText(q.getQuestionText());
            detail.setOptionA(q.getOptionA());
            detail.setOptionB(q.getOptionB());
            detail.setOptionC(q.getOptionC());
            detail.setOptionD(q.getOptionD());
            detail.setCorrectOption(q.getCorrectOption());
            detail.setSelectedOption(selected != null ? selected : "");

            boolean correct = selected != null && selected.equalsIgnoreCase(q.getCorrectOption());
            detail.setCorrect(correct);
            if (correct) score++;

            details.add(detail);
        }

        int total = questions.size();
        double percentage = total > 0 ? Math.round((score * 100.0 / total) * 100.0) / 100.0 : 0.0;

        QuizAttempt attempt = new QuizAttempt();
        attempt.setStudentId(student.getId());
        attempt.setQuizId(quizId);
        attempt.setScore(score);
        attempt.setTotalQuestions(total);
        attempt.setPercentage(percentage);

        int attemptId = attemptDAO.saveAttempt(attempt, details);

        // Clear quiz session attributes
        session.removeAttribute("quizStartTime");
        session.removeAttribute("quizTimeLimitMs");
        session.removeAttribute("activeQuizId");

        if (attemptId > 0) {
            resp.sendRedirect(req.getContextPath() + "/student/result?attemptId=" + attemptId);
        } else {
            req.setAttribute("error", "Failed to save your quiz results. Please contact admin.");
            req.getRequestDispatcher("/jsp/student/dashboard.jsp").forward(req, resp);
        }
    }
}
