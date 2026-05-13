package com.bank.servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bank.dao.AccountDAO;
import com.bank.dao.BeneficiaryDAO;
import com.bank.dao.TransactionDAO;
import com.bank.model.Account;
import com.bank.model.Beneficiary;
import com.bank.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/transfer")
public class TransferServlet extends HttpServlet {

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
            req.setAttribute("accounts", accounts);
            req.setAttribute("beneficiaries", beneficiaries);
            req.getRequestDispatcher("/WEB-INF/views/transfer.jsp").forward(req, res);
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
            int fromAccountId = Integer.parseInt(req.getParameter("fromAccountId"));
            String toAccountNum = req.getParameter("toAccountNumber").trim();
            BigDecimal amount = new BigDecimal(req.getParameter("amount"));
            String description = req.getParameter("description");

            Account fromAcc = accountDAO.findById(fromAccountId);
            if (fromAcc == null || fromAcc.getUserId() != user.getId()) {
                throw new Exception("Invalid account selected.");
            }

            transactionDAO.transfer(fromAccountId, toAccountNum, amount, description);

            req.getSession().setAttribute("success", "Transfer of ₹" + amount + " completed successfully!");
            res.sendRedirect(req.getContextPath() + "/dashboard");

        } catch (Exception e) {
            // ✅ Wrap the DAO calls in their own try-catch to handle SQLException
            List<Account> accounts = new ArrayList<>();
            List<Beneficiary> beneficiaries = new ArrayList<>();
            try {
                accounts = accountDAO.getAccountsByUser(user.getId());
                beneficiaries = beneficiaryDAO.getByUser(user.getId());
            } catch (SQLException sqlEx) {
                // silently ignore — empty lists will show on the form
            }
            req.setAttribute("accounts", accounts);
            req.setAttribute("beneficiaries", beneficiaries);
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/transfer.jsp").forward(req, res);
        }
    }
}
