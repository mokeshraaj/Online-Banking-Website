package com.bank.servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bank.dao.AccountDAO;
import com.bank.dao.TransactionDAO;
import com.bank.model.Account;
import com.bank.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/deposit")
public class DepositServlet extends HttpServlet {

    private final AccountDAO accountDAO = new AccountDAO();
    private final TransactionDAO transactionDAO = new TransactionDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        User user = (User) session.getAttribute("user");
        try {
            req.setAttribute("accounts", accountDAO.getAccountsByUser(user.getId()));
            req.getRequestDispatcher("/WEB-INF/views/deposit.jsp").forward(req, res);
        } catch (Exception e) {
            res.sendRedirect(req.getContextPath() + "/dashboard");
        }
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
        try {
            int accountId = Integer.parseInt(req.getParameter("accountId"));
            BigDecimal amount = new BigDecimal(req.getParameter("amount"));
            String description = req.getParameter("description");

            Account acc = accountDAO.findById(accountId);
            if (acc == null || acc.getUserId() != user.getId()) {
                throw new Exception("Invalid account.");
            }

            transactionDAO.deposit(accountId, amount, description);
            req.getSession().setAttribute("success", "₹" + amount + " deposited successfully!");
            res.sendRedirect(req.getContextPath() + "/dashboard");

        } catch (Exception e) {
            // ✅ Wrap DAO call in its own try-catch to handle SQLException
            List<Account> accounts = new ArrayList<>();
            try {
                accounts = accountDAO.getAccountsByUser(user.getId());
            } catch (SQLException sqlEx) {
                // silently ignore — empty list will show on form
            }
            req.setAttribute("accounts", accounts);
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/deposit.jsp").forward(req, res);
        }
    }
}
