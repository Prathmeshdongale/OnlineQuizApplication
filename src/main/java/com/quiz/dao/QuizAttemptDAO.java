package com.quiz.dao;

import com.quiz.model.AttemptDetail;
import com.quiz.model.QuizAttempt;
import com.quiz.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class QuizAttemptDAO {

    /**
     * Saves the attempt header and all per-question details in a single transaction.
     * Returns the new attempt ID, or -1 on failure.
     */
    public int saveAttempt(QuizAttempt attempt, List<AttemptDetail> details) {
        String insertAttempt =
            "INSERT INTO quiz_attempts (student_id, quiz_id, score, total_questions, percentage) VALUES (?, ?, ?, ?, ?)";
        String insertDetail =
            "INSERT INTO attempt_details (attempt_id, question_id, selected_option, correct_option, is_correct) VALUES (?, ?, ?, ?, ?)";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            int attemptId;
            try (PreparedStatement ps = conn.prepareStatement(insertAttempt, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, attempt.getStudentId());
                ps.setInt(2, attempt.getQuizId());
                ps.setInt(3, attempt.getScore());
                ps.setInt(4, attempt.getTotalQuestions());
                ps.setDouble(5, attempt.getPercentage());
                ps.executeUpdate();
                ResultSet keys = ps.getGeneratedKeys();
                if (!keys.next()) { conn.rollback(); return -1; }
                attemptId = keys.getInt(1);
            }

            try (PreparedStatement ps = conn.prepareStatement(insertDetail)) {
                for (AttemptDetail d : details) {
                    ps.setInt(1, attemptId);
                    ps.setInt(2, d.getQuestionId());
                    ps.setString(3, d.getSelectedOption());
                    ps.setString(4, d.getCorrectOption());
                    ps.setBoolean(5, d.isCorrect());
                    ps.addBatch();
                }
                ps.executeBatch();
            }

            conn.commit();
            return attemptId;

        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            return -1;
        } finally {
            if (conn != null) {
                try { conn.setAutoCommit(true); conn.close(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
        }
    }

    public QuizAttempt getAttemptById(int attemptId) {
        String sql = "SELECT qa.*, q.title AS quiz_title FROM quiz_attempts qa " +
                     "JOIN quizzes q ON qa.quiz_id = q.id WHERE qa.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, attemptId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapAttempt(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<QuizAttempt> getAttemptsByStudentId(int studentId) {
        List<QuizAttempt> list = new ArrayList<>();
        String sql = "SELECT qa.*, q.title AS quiz_title FROM quiz_attempts qa " +
                     "JOIN quizzes q ON qa.quiz_id = q.id WHERE qa.student_id = ? " +
                     "ORDER BY qa.attempted_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapAttempt(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<AttemptDetail> getDetailsByAttemptId(int attemptId) {
        List<AttemptDetail> list = new ArrayList<>();
        String sql = "SELECT ad.*, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d " +
                     "FROM attempt_details ad JOIN questions q ON ad.question_id = q.id " +
                     "WHERE ad.attempt_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, attemptId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                AttemptDetail d = new AttemptDetail();
                d.setId(rs.getInt("id"));
                d.setAttemptId(rs.getInt("attempt_id"));
                d.setQuestionId(rs.getInt("question_id"));
                d.setQuestionText(rs.getString("question_text"));
                d.setOptionA(rs.getString("option_a"));
                d.setOptionB(rs.getString("option_b"));
                d.setOptionC(rs.getString("option_c"));
                d.setOptionD(rs.getString("option_d"));
                d.setSelectedOption(rs.getString("selected_option"));
                d.setCorrectOption(rs.getString("correct_option"));
                d.setCorrect(rs.getBoolean("is_correct"));
                list.add(d);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private QuizAttempt mapAttempt(ResultSet rs) throws SQLException {
        QuizAttempt a = new QuizAttempt();
        a.setId(rs.getInt("id"));
        a.setStudentId(rs.getInt("student_id"));
        a.setQuizId(rs.getInt("quiz_id"));
        a.setQuizTitle(rs.getString("quiz_title"));
        a.setScore(rs.getInt("score"));
        a.setTotalQuestions(rs.getInt("total_questions"));
        a.setPercentage(rs.getDouble("percentage"));
        a.setAttemptedAt(rs.getString("attempted_at"));
        return a;
    }
}
