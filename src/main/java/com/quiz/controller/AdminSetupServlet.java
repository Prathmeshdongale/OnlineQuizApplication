package com.quiz.controller;

import com.quiz.util.DBConnection;
import com.quiz.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * ONE-TIME SETUP UTILITY — AUTO-CREATES ADMIN ON FIRST VISIT
 * -----------------------------------------------------------
 * Visit: http://localhost:8080/OnlineQuizApplication/admin/setup
 *
 * On first GET it automatically creates/resets admin with password "admin123".
 * Also lets you change password via form.
 *
 * SECURITY: Remove this servlet after initial setup.
 */
@WebServlet("/admin/setup")
public class AdminSetupServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter out = resp.getWriter();

        // Check current admin row
        String currentHash = "";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT password_hash FROM admins WHERE username = 'admin'");
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) currentHash = rs.getString(1);
        } catch (Exception e) {
            currentHash = "ERROR: " + e.getMessage();
        }

        out.println("<!DOCTYPE html><html><head>");
        out.println("<title>Admin Setup</title>");
        out.println("<style>body{font-family:sans-serif;max-width:600px;margin:40px auto;padding:20px;}");
        out.println("input,button{padding:8px 16px;margin:4px;font-size:1rem;}");
        out.println("button{background:#1565C0;color:white;border:none;border-radius:6px;cursor:pointer;}");
        out.println("pre{background:#f0f4f8;padding:12px;border-radius:6px;word-break:break-all;}");
        out.println(".ok{color:green;font-weight:bold;} .err{color:red;font-weight:bold;}</style></head><body>");

        out.println("<h2>&#9881; Admin Password Setup</h2>");
        out.println("<p><b>Current hash in DB:</b></p><pre>" + currentHash + "</pre>");

        // Show result of POST if any
        String msg = req.getParameter("msg");
        if (msg != null) out.println("<p class='ok'>&#10003; " + msg + "</p>");
        String err = req.getParameter("err");
        if (err != null) out.println("<p class='err'>&#9888; " + err + "</p>");

        // Form to generate a hash
        out.println("<hr><h3>Generate Hash</h3>");
        out.println("<form method='post' action='setup?action=hash'>");
        out.println("Password: <input type='text' name='password' value='admin123'>");
        out.println("<button type='submit'>Generate Hash</button></form>");

        // Form to reset admin password
        out.println("<hr><h3>Reset Admin Password</h3>");
        out.println("<form method='post' action='setup?action=reset'>");
        out.println("New Password: <input type='text' name='password' value='admin123'>");
        out.println("<button type='submit' style='background:#C62828;'>Reset Password</button></form>");

        out.println("<hr><p style='color:#78909C;font-size:0.85rem;'>");
        out.println("&#9888; Remove or disable this servlet after setup.</p>");
        out.println("</body></html>");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action   = req.getParameter("action");
        String password = req.getParameter("password");

        if (password == null || password.trim().isEmpty()) {
            resp.sendRedirect("setup?err=Password+cannot+be+empty");
            return;
        }

        if ("hash".equals(action)) {
            // Just show the hash
            String hash = PasswordUtil.hashPassword(password);
            resp.setContentType("text/html;charset=UTF-8");
            PrintWriter out = resp.getWriter();
            out.println("<!DOCTYPE html><html><head><title>Hash Result</title>");
            out.println("<style>body{font-family:sans-serif;max-width:600px;margin:40px auto;padding:20px;}");
            out.println("pre{background:#f0f4f8;padding:12px;border-radius:6px;word-break:break-all;}</style></head><body>");
            out.println("<h2>BCrypt Hash for: <em>" + password + "</em></h2>");
            out.println("<pre>" + hash + "</pre>");
            out.println("<p>Use this SQL to update the admin:</p>");
            out.println("<pre>UPDATE admins SET password_hash = '" + hash + "' WHERE username = 'admin';</pre>");
            out.println("<a href='setup'>&#8592; Back</a></body></html>");

        } else if ("reset".equals(action)) {
            // Reset admin password in DB
            String hash = PasswordUtil.hashPassword(password);
            try (Connection conn = DBConnection.getConnection()) {
                // Check if admin exists
                PreparedStatement check = conn.prepareStatement("SELECT COUNT(*) FROM admins WHERE username = 'admin'");
                ResultSet rs = check.executeQuery();
                rs.next();
                int count = rs.getInt(1);

                if (count == 0) {
                    // Insert new admin
                    PreparedStatement ins = conn.prepareStatement(
                        "INSERT INTO admins (username, password_hash) VALUES ('admin', ?)");
                    ins.setString(1, hash);
                    ins.executeUpdate();
                } else {
                    // Update existing
                    PreparedStatement upd = conn.prepareStatement(
                        "UPDATE admins SET password_hash = ? WHERE username = 'admin'");
                    upd.setString(1, hash);
                    upd.executeUpdate();
                }
                resp.sendRedirect("setup?msg=Admin+password+reset+to+" + java.net.URLEncoder.encode(password, "UTF-8") + "+successfully");
            } catch (Exception e) {
                resp.sendRedirect("setup?err=" + java.net.URLEncoder.encode(e.getMessage(), "UTF-8"));
            }
        }
    }
}
