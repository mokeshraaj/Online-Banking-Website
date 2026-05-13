package com.bank.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.bank.model.Beneficiary;
import com.bank.util.DBConnection;

public class BeneficiaryDAO {

    public boolean add(int userId, String name, String accountNumber, String bankName) throws SQLException {
        String sql = "INSERT INTO beneficiaries (user_id,name,account_number,bank_name) VALUES(?,?,?,?)";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, name);
            ps.setString(3, accountNumber);
            ps.setString(4, bankName);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean delete(int id, int userId) throws SQLException {
        String sql = "DELETE FROM beneficiaries WHERE id=? AND user_id=?";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        }
    }

    public List<Beneficiary> getByUser(int userId) throws SQLException {
        List<Beneficiary> list = new ArrayList<>();
        String sql = "SELECT * FROM beneficiaries WHERE user_id=? ORDER BY added_at DESC";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Beneficiary b = new Beneficiary();
                    b.setId(rs.getInt("id"));
                    b.setUserId(rs.getInt("user_id"));
                    b.setName(rs.getString("name"));
                    b.setAccountNumber(rs.getString("account_number"));
                    b.setBankName(rs.getString("bank_name"));
                    Timestamp ts = rs.getTimestamp("added_at");
                    if (ts != null) {
                        b.setAddedAt(ts.toLocalDateTime());
                    }
                    list.add(b);
                }
            }
        }
        return list;
    }
}
