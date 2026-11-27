package com.vladt.lab6.model;

public enum UserStatus {
    ACTIVE,
    BLOCKED;

    public boolean isActive() {
        return this == ACTIVE;
    }
}
