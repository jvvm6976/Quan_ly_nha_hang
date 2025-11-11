package model;

import java.sql.Timestamp;

/**
 * Bill model stores only the essential fields, no nested entity references.
 */
public class Bill {
    private String id;
    private Float totalPrice;
    private Timestamp paymentTime;
    private String note;

    private Integer customerId;
    private String customerName;
    private String customerPhone;
    private Integer sellerId;
    private String sellerName;

    public Bill() {
    }

    public Bill(String id, Float totalPrice, Timestamp paymentTime, String note,
                Integer customerId, String customerName, String customerPhone,
                Integer sellerId, String sellerName) {
        this.id = id;
        this.totalPrice = totalPrice;
        this.paymentTime = paymentTime;
        this.note = note;
        this.customerId = customerId;
        this.customerName = customerName;
        this.customerPhone = customerPhone;
        this.sellerId = sellerId;
        this.sellerName = sellerName;
    }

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

    public String getCustomerPhone() {
        return customerPhone;
    }

    public void setCustomerPhone(String customerPhone) {
        this.customerPhone = customerPhone;
    }

    public Integer getSellerId() {
        return sellerId;
    }

    public void setSellerId(Integer sellerId) {
        this.sellerId = sellerId;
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
                ", sellerId=" + sellerId +
                '}';
    }
}
