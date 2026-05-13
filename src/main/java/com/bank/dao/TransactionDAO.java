package com.bank.dao;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.bank.model.Account;
import com.bank.model.Transaction;
import com.bank.util.DBConnection;

public class TransactionDAO {

    private final AccountDAO accountDAO = new AccountDAO();

    /**
     * Deposit money into an account (auto-commit)
     */
    public boolean deposit(int accountId, BigDecimal amount, String description) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                Account acc = accountDAO.findById(accountId);
                BigDecimal newBal = acc.getBalance().add(amount);
                accountDAO.updateBalance(conn, accountId, newBal);
                insertTransaction(conn, 0, accountId, "DEPOSIT", amount, description, "SUCCESS");
                conn.commit();
                return true;
            } catch (Exception e) {
                conn.rollback();
                throw e;
            }
        }
    }

    /**
     * Withdraw money from an account
     */
    public boolean withdraw(int accountId, BigDecimal amount, String description) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                Account acc = accountDAO.findById(accountId);
                if (acc.getBalance().compareTo(amount) < 0) {
                    throw new SQLException("Insufficient balance");
                }
                BigDecimal newBal = acc.getBalance().subtract(amount);
                accountDAO.updateBalance(conn, accountId, newBal);
                insertTransaction(conn, accountId, 0, "WITHDRAWAL", amount, description, "SUCCESS");
                conn.commit();
                return true;
            } catch (Exception e) {
                conn.rollback();
                throw e;
            }
        }
    }

    /**
     * Transfer money between two accounts — wrapped in a single transaction
     */
    public boolean transfer(int fromId, String toAccountNumber, BigDecimal amount, String description)
            throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                Account from = accountDAO.findById(fromId);
                Account to = accountDAO.findByAccountNumber(toAccountNumber);

                if (to == null) {
                    throw new SQLException("Destination account not found");
                }
                if (from.getBalance().compareTo(amount) < 0) {
                    throw new SQLException("Insufficient balance");
                }
                if (from.getId() == to.getId()) {
                    throw new SQLException("Cannot transfer to same account");
                }

                accountDAO.updateBalance(conn, from.getId(), from.getBalance().subtract(amount));
                accountDAO.updateBalance(conn, to.getId(), to.getBalance().add(amount));
                insertTransaction(conn, from.getId(), to.getId(), "TRANSFER", amount, description, "SUCCESS");

                conn.commit();
                return true;
            } catch (Exception e) {
                conn.rollback();
                throw e;
            }
        }
    }

    /**
     * Fetch recent transactions for a given account
     */
    public List<Transaction> getTransactionsByAccount(int accountId, int limit) throws SQLException {
        List<Transaction> list = new ArrayList<>();
        String sql = """
            SELECT t.*,
                   a1.account_number AS from_num,
                   a2.account_number AS to_num
            FROM transactions t
            LEFT JOIN accounts a1 ON t.from_account_id = a1.id
            LEFT JOIN accounts a2 ON t.to_account_id   = a2.id
            WHERE t.from_account_id=? OR t.to_account_id=?
            ORDER BY t.created_at DESC
            LIMIT ?
            """;
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, accountId);
            ps.setInt(2, accountId);
            ps.setInt(3, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(map(rs));
                }
            }
        }
        return list;
    }

    /**
     * All transactions (admin)
     */
    public List<Transaction> getAllTransactions(int limit) throws SQLException {
        List<Transaction> list = new ArrayList<>();
        String sql = """
            SELECT t.*,
                   a1.account_number AS from_num,
                   a2.account_number AS to_num
            FROM transactions t
            LEFT JOIN accounts a1 ON t.from_account_id = a1.id
            LEFT JOIN accounts a2 ON t.to_account_id   = a2.id
            ORDER BY t.created_at DESC LIMIT ?
            """;
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(map(rs));
                }
            }
        }
        return list;
    }

    private void insertTransaction(Connection conn, int fromId, int toId,
            String type, BigDecimal amount, String desc, String status)
            throws SQLException {
        String sql = "INSERT INTO transactions (from_account_id,to_account_id,transaction_type,amount,description,status)"
                + " VALUES(?,?,?,?,?,?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setObject(1, fromId == 0 ? null : fromId);
            ps.setObject(2, toId == 0 ? null : toId);
            ps.setString(3, type);
            ps.setBigDecimal(4, amount);
            ps.setString(5, desc);
            ps.setString(6, status);
            ps.executeUpdate();
        }
    }

    private Transaction map(ResultSet rs) throws SQLException {
        Transaction t = new Transaction();
        t.setId(rs.getInt("id"));
        t.setTransactionType(rs.getString("transaction_type"));
        t.setAmount(rs.getBigDecimal("amount"));
        t.setDescription(rs.getString("description"));
        t.setStatus(rs.getString("status"));
        t.setFromAccountNumber(rs.getString("from_num"));
        t.setToAccountNumber(rs.getString("to_num"));
        Timestamp ts = rs.getTimestamp("created_at");
        if (ts != null) {
            t.setCreatedAt(ts.toLocalDateTime());
        }
        return t;
    }
}
