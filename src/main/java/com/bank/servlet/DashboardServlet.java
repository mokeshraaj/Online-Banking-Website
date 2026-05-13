package com.bank.servlet;

import java.io.IOException;
import java.util.List;

import com.bank.dao.AccountDAO;
import com.bank.dao.BeneficiaryDAO;
import com.bank.dao.TransactionDAO;
import com.bank.model.Account;
import com.bank.model.Beneficiary;
import com.bank.model.Transaction;
import com.bank.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final AccountDAO accountDAO = new AccountDAO();
    private final TransactionDAO transactionDAO = new TransactionDAO();
    private final BeneficiaryDAO beneficiaryDAO = new BeneficiaryDAO();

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
            List<Account> accounts = accountDAO.getAccountsByUser(user.getId());
            List<Beneficiary> beneficiaries = beneficiaryDAO.getByUser(user.getId());

            // Transactions for first account (most recent 10)
            List<Transaction> transactions = accounts.isEmpty() ? List.of()
                    : transactionDAO.getTransactionsByAccount(accounts.get(0).getId(), 10);

            req.setAttribute("accounts", accounts);
            req.setAttribute("transactions", transactions);
            req.setAttribute("beneficiaries", beneficiaries);
            req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, res);

        } catch (Exception e) {
            req.setAttribute("error", "Failed to load dashboard: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, res);
        }
    }
}
