package com.bank.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public class Transaction {

    private int id, fromAccountId, toAccountId;
    private String transactionType, description, status;
    private String fromAccountNumber, toAccountNumber; // display only
    private BigDecimal amount;
    private LocalDateTime createdAt;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getFromAccountId() {
        return fromAccountId;
    }

    public void setFromAccountId(int f) {
        this.fromAccountId = f;
    }

    public int getToAccountId() {
        return toAccountId;
    }

    public void setToAccountId(int t) {
        this.toAccountId = t;
    }

    public String getTransactionType() {
        return transactionType;
    }

    public void setTransactionType(String t) {
        this.transactionType = t;
    }

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal a) {
        this.amount = a;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String d) {
        this.description = d;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String s) {
        this.status = s;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime t) {
        this.createdAt = t;
    }

    public String getFromAccountNumber() {
        return fromAccountNumber;
    }

    public void setFromAccountNumber(String n) {
        this.fromAccountNumber = n;
    }

    public String getToAccountNumber() {
        return toAccountNumber;
    }

    public void setToAccountNumber(String n) {
        this.toAccountNumber = n;
    }
}
