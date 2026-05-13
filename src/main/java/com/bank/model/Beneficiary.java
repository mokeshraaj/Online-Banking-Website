package com.bank.model;

import java.time.LocalDateTime;

public class Beneficiary {

    private int id, userId;
    private String name, accountNumber, bankName;
    private LocalDateTime addedAt;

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

    public String getName() {
        return name;
    }

    public void setName(String n) {
        this.name = n;
    }

    public String getAccountNumber() {
        return accountNumber;
    }

    public void setAccountNumber(String a) {
        this.accountNumber = a;
    }

    public String getBankName() {
        return bankName;
    }

    public void setBankName(String b) {
        this.bankName = b;
    }

    public LocalDateTime getAddedAt() {
        return addedAt;
    }

    public void setAddedAt(LocalDateTime t) {
        this.addedAt = t;
    }
}
