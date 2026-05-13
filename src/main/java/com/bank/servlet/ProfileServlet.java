package com.bank.servlet;

import java.io.IOException;

import com.bank.dao.UserDAO;
import com.bank.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = req.getParameter("action");

        try {
            if ("updateProfile".equals(action)) {
                String fullName = req.getParameter("fullName");
                String phone = req.getParameter("phone");
                userDAO.updateProfile(user.getId(), fullName, phone);
                user.setFullName(fullName);
                user.setPhone(phone);
                session.setAttribute("user", user);
                req.setAttribute("success", "Profile updated successfully.");

            } else if ("changePassword".equals(action)) {
                String currentPw = req.getParameter("currentPassword");
                String newPw = req.getParameter("newPassword");
                String confirmPw = req.getParameter("confirmPassword");

                User check = userDAO.authenticate(user.getEmail(), currentPw);
                if (check == null) {
                    throw new Exception("Current password is incorrect.");
                }
                if (!newPw.equals(confirmPw)) {
                    throw new Exception("New passwords do not match.");
                }
                if (newPw.length() < 8) {
                    throw new Exception("Password must be at least 8 characters.");
                }

                userDAO.changePassword(user.getId(), newPw);
                req.setAttribute("success", "Password changed successfully.");
            }
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
        }
        req.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(req, res);
    }
}
