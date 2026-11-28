package com.quiz.controller;

import com.quiz.dao.QuestionDAO;
import com.quiz.dao.QuizDAO;
import com.quiz.model.Question;
import com.quiz.util.ValidationUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin/question")
public class AdminQuestionServlet extends HttpServlet {

    private final QuestionDAO questionDAO = new QuestionDAO();
    private final QuizDAO quizDAO         = new QuizDAO();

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
            case "list" -> {
                int quizId = Integer.parseInt(req.getParameter("quizId"));
                req.setAttribute("quiz", quizDAO.getQuizById(quizId));
                req.setAttribute("questions", questionDAO.getQuestionsByQuizId(quizId));
                req.getRequestDispatcher("/jsp/admin/question-list.jsp").forward(req, resp);
            }
            case "add" -> {
                int quizId = Integer.parseInt(req.getParameter("quizId"));
                req.setAttribute("quizId", quizId);
                req.setAttribute("quiz", quizDAO.getQuizById(quizId));
                req.getRequestDispatcher("/jsp/admin/question-form.jsp").forward(req, resp);
            }
            case "edit" -> {
                int qId = Integer.parseInt(req.getParameter("id"));
                Question q = questionDAO.getQuestionById(qId);
                req.setAttribute("question", q);
                req.setAttribute("quiz", quizDAO.getQuizById(q.getQuizId()));
                req.getRequestDispatcher("/jsp/admin/question-form.jsp").forward(req, resp);
            }
            case "delete" -> {
                int qId    = Integer.parseInt(req.getParameter("id"));
                int quizId = Integer.parseInt(req.getParameter("quizId"));
                questionDAO.deleteQuestion(qId);
                resp.sendRedirect(req.getContextPath() + "/admin/question?action=list&quizId=" + quizId);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(req)) {
            resp.sendRedirect(req.getContextPath() + "/admin/login");
            return;
        }

        String action        = req.getParameter("action");
        String questionText  = req.getParameter("questionText");
        String optionA       = req.getParameter("optionA");
        String optionB       = req.getParameter("optionB");
        String optionC       = req.getParameter("optionC");
        String optionD       = req.getParameter("optionD");
        String correctOption = req.getParameter("correctOption");
        String orderParam    = req.getParameter("questionOrder");
        String quizIdParam   = req.getParameter("quizId");

        int quizId = Integer.parseInt(quizIdParam);

        if (ValidationUtil.isNullOrEmpty(questionText) || ValidationUtil.isNullOrEmpty(optionA)
                || ValidationUtil.isNullOrEmpty(optionB) || ValidationUtil.isNullOrEmpty(optionC)
                || ValidationUtil.isNullOrEmpty(optionD) || ValidationUtil.isNullOrEmpty(correctOption)) {
            req.setAttribute("error", "All fields are required.");
            req.setAttribute("quizId", quizId);
            req.setAttribute("quiz", quizDAO.getQuizById(quizId));
            req.getRequestDispatcher("/jsp/admin/question-form.jsp").forward(req, resp);
            return;
        }

        int order = 1;
        try { order = Integer.parseInt(orderParam); } catch (NumberFormatException ignored) {}

        Question question = new Question();
        question.setQuizId(quizId);
        question.setQuestionText(ValidationUtil.sanitize(questionText));
        question.setOptionA(ValidationUtil.sanitize(optionA));
        question.setOptionB(ValidationUtil.sanitize(optionB));
        question.setOptionC(ValidationUtil.sanitize(optionC));
        question.setOptionD(ValidationUtil.sanitize(optionD));
        question.setCorrectOption(correctOption.toUpperCase());
        question.setQuestionOrder(order);

        if ("add".equals(action)) {
            questionDAO.addQuestion(question);
        } else if ("edit".equals(action)) {
            question.setId(Integer.parseInt(req.getParameter("questionId")));
            questionDAO.updateQuestion(question);
        }

        resp.sendRedirect(req.getContextPath() + "/admin/question?action=list&quizId=" + quizId);
    }
}
