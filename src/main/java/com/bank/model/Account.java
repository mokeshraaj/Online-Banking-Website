package com.bank.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public class Account {

    private int id, userId;
    private String accountNumber, accountType;
    private BigDecimal balance;
    private boolean active;
    private LocalDateTime createdAt;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int u) {
        this.userId = u;
    }

    public String getAccountNumber() {
        return accountNumber;
    }

    public void setAccountNumber(String n) {
        this.accountNumber = n;
    }

    public String getAccountType() {
        return accountType;
    }

    public void setAccountType(String t) {
        this.accountType = t;
    }

    public BigDecimal getBalance() {
        return balance;
    }

    public void setBalance(BigDecimal b) {
        this.balance = b;
    }

    public boolean isActive() {
        return active;
    }

    public void setActive(boolean a) {
        this.active = a;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime t) {
        this.createdAt = t;
    }
}
