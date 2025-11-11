package model;


public class CustomerStatistics extends Customer {
    private Integer totalBill;    // Tổng số đơn hàng
    private Float totalRevenue;     // Tổng doanh thu

    public CustomerStatistics() {
        super();
    }

    public CustomerStatistics(Customer baseCustomer, Integer totalBill, Float totalRevenue) {
        super();
        if (baseCustomer != null) {
            this.setId(baseCustomer.getId());
            this.setName(baseCustomer.getName());
            this.setPhone(baseCustomer.getPhone());
            this.setEmail(baseCustomer.getEmail());
            this.setAddress(baseCustomer.getAddress());
            this.setNote(baseCustomer.getNote());
        }
        this.totalBill = totalBill;
        this.totalRevenue = totalRevenue;
    }

    public Integer gettotalBill() {
        return totalBill;
    }

    public void settotalBill(Integer totalBill) {
        this.totalBill = totalBill;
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
                "customerId=" + getId() +
                ", totalBill=" + totalBill +
                ", totalRevenue=" + totalRevenue +
                '}';
    }
}
