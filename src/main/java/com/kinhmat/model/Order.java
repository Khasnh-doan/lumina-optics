package com.kinhmat.model;

import java.util.List;

public class Order {
    private int id, customerId;
    private String customerName, customerPhone, customerAddress, status, note, createdAt, paymentMethod;
    private long totalAmount;
    private List<OrderDetail> details;

    public int getId() {
        return id;
    }

    public void setId(int v) {
        this.id = v;
    }

    public int getCustomerId() {
        return customerId;
    }

    public void setCustomerId(int v) {
        this.customerId = v;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String v) {
        this.customerName = v;
    }

    public String getCustomerPhone() {
        return customerPhone;
    }

    public void setCustomerPhone(String v) {
        this.customerPhone = v;
    }

    public String getCustomerAddress() {
        return customerAddress;
    }

    public void setCustomerAddress(String v) {
        this.customerAddress = v;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String v) {
        this.status = v;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String v) {
        this.note = v;
    }

    public String getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(String v) {
        this.createdAt = v;
    }

    public long getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(long v) {
        this.totalAmount = v;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String v) {
        this.paymentMethod = v;
    }

    public List<OrderDetail> getDetails() {
        return details;
    }

    public void setDetails(List<OrderDetail> v) {
        this.details = v;
    }

    public String getStatusLabel() {
        return switch (status == null ? "" : status) {
            case "pending" -> "Chờ xác nhận";
            case "confirmed" -> "Đã xác nhận";
            case "shipping" -> "Đang giao";
            case "done" -> "Hoàn thành";
            case "cancelled" -> "Đã hủy";
            default -> status;
        };
    }

    public String getStatusClass() {
        return switch (status == null ? "" : status) {
            case "done" -> "badge-success";
            case "cancelled" -> "badge-danger";
            case "shipping" -> "badge-info";
            case "confirmed" -> "badge-primary";
            default -> "badge-warning";
        };
    }
}
