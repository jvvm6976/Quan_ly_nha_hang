package model;

import java.sql.Timestamp;

/**
 * Model class cho tblBill
 * Đại diện cho hóa đơn trong hệ thống
 */
public class Bill {
    private String id;
    private Float totalPrice;
    private Timestamp paymentTime;
    private String note;

    // Foreign keys
    private Integer sellerId;
    private Integer foodOrderId;
    private Integer customerId;

    // Thông tin bổ sung từ JOIN (không lưu trong DB)
    private String customerName;
    private String sellerName;

    // Constructors
    public Bill() {
    }

    public Bill(String id, Float totalPrice, Timestamp paymentTime, String note,
                Integer sellerId, Integer foodOrderId, Integer customerId) {
        this.id = id;
        this.totalPrice = totalPrice;
        this.paymentTime = paymentTime;
        this.note = note;
        this.sellerId = sellerId;
        this.foodOrderId = foodOrderId;
        this.customerId = customerId;
    }

    // Getters and Setters
    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public Float getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(Float totalPrice) {
        this.totalPrice = totalPrice;
    }

    public Timestamp getPaymentTime() {
        return paymentTime;
    }

    public void setPaymentTime(Timestamp paymentTime) {
        this.paymentTime = paymentTime;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    public Integer getSellerId() {
        return sellerId;
    }

    public void setSellerId(Integer sellerId) {
        this.sellerId = sellerId;
    }

    public Integer getFoodOrderId() {
        return foodOrderId;
    }

    public void setFoodOrderId(Integer foodOrderId) {
        this.foodOrderId = foodOrderId;
    }

    public Integer getCustomerId() {
        return customerId;
    }

    public void setCustomerId(Integer customerId) {
        this.customerId = customerId;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getSellerName() {
        return sellerName;
    }

    public void setSellerName(String sellerName) {
        this.sellerName = sellerName;
    }

    @Override
    public String toString() {
        return "Bill{" +
                "id='" + id + '\'' +
                ", totalPrice=" + totalPrice +
                ", paymentTime=" + paymentTime +
                ", customerId=" + customerId +
                ", customerName='" + customerName + '\'' +
                '}';
    }
}
