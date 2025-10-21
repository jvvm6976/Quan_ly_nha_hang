package model;

/**
 * Model class cho thống kê khách hàng theo doanh thu
 * Được sử dụng để hiển thị thông tin thống kê trong module 2
 */
public class CustomerStatistics {
    private Integer customerId;
    private String customerName;
    private String phone;
    private String email;
    private Integer totalOrders;    // Tổng số đơn hàng
    private Float totalRevenue;     // Tổng doanh thu

    // Constructors
    public CustomerStatistics() {
    }

    public CustomerStatistics(Integer customerId, String customerName, String phone,
                              String email, Integer totalOrders, Float totalRevenue) {
        this.customerId = customerId;
        this.customerName = customerName;
        this.phone = phone;
        this.email = email;
        this.totalOrders = totalOrders;
        this.totalRevenue = totalRevenue;
    }

    // Getters and Setters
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

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public Integer getTotalOrders() {
        return totalOrders;
    }

    public void setTotalOrders(Integer totalOrders) {
        this.totalOrders = totalOrders;
    }

    public Float getTotalRevenue() {
        return totalRevenue;
    }

    public void setTotalRevenue(Float totalRevenue) {
        this.totalRevenue = totalRevenue;
    }

    @Override
    public String toString() {
        return "CustomerStatistics{" +
                "customerId=" + customerId +
                ", customerName='" + customerName + '\'' +
                ", totalOrders=" + totalOrders +
                ", totalRevenue=" + totalRevenue +
                '}';
    }
}
