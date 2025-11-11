package dao;

import model.CustomerStatistics;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO class cho thống kê khách hàng theo doanh thu
 * Kế thừa từ lớp DAO base
 */
public class CustomerStatisticsDAO extends DAO {

    public CustomerStatisticsDAO() {
        super();
    }

    /**
     * Lấy danh sách khách hàng theo doanh thu trong khoảng thời gian
     *
     * @param startDate Thời gian bắt đầu
     * @param endDate   Thời gian kết thúc
     * @return List của CustomerStatistics
     * @throws SQLException
     */
    public List<CustomerStatistics> getCustomerList(Timestamp startDate, Timestamp endDate) throws SQLException {
        if (startDate == null || endDate == null) {
            throw new IllegalArgumentException("startDate và endDate là bắt buộc");
        }
        List<CustomerStatistics> customerList = new ArrayList<>();

        String sql = "SELECT " +
                "    c.tblMemberId AS customerId, " +
                "    m.name AS customerName, " +
                "    m.phone, " +
                "    m.email, " +
                "    COUNT(DISTINCT b.id) AS totalBill, " +
                "    COALESCE(SUM(b.totalPrice), 0) AS totalRevenue " +
                "FROM tblCustomer c " +
                "INNER JOIN tblMember m ON c.tblMemberId = m.id " +
                "INNER JOIN tblBill b ON c.tblMemberId = b.tblCustomerId " +
                "WHERE b.paymentTime BETWEEN ? AND ? " +
                "GROUP BY c.tblMemberId, m.name, m.phone, m.email " +
                "ORDER BY totalRevenue DESC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setTimestamp(1, startDate);
            ps.setTimestamp(2, endDate);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CustomerStatistics stat = new CustomerStatistics();
                    stat.setId(rs.getInt("customerId"));
                    stat.setName(rs.getString("customerName"));
                    stat.setPhone(rs.getString("phone"));
                    stat.setEmail(rs.getString("email"));
                    stat.settotalBill(rs.getInt("totalBill"));
                    stat.setTotalRevenue(rs.getFloat("totalRevenue"));
                    customerList.add(stat);
                }
            }
        }

        return customerList;
    }

    /**
     * Tính tổng doanh thu của tất cả khách hàng trong khoảng thời gian.
     */
    public float getTotalRevenue(Timestamp startDate, Timestamp endDate) throws SQLException {
        if (startDate == null || endDate == null) {
            throw new IllegalArgumentException("startDate và endDate là bắt buộc");
        }
        String sql = "SELECT COALESCE(SUM(b.totalPrice), 0) AS totalRevenue FROM tblBill b " +
                "WHERE b.paymentTime BETWEEN ? AND ?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, startDate);
            ps.setTimestamp(2, endDate);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getFloat("totalRevenue");
                }
            }
        }
        return 0f;
    }

    /**
     * Đếm số khách hàng phát sinh doanh thu trong khoảng thời gian.
     */
    public int getCustomerCount(Timestamp startDate, Timestamp endDate) throws SQLException {
        if (startDate == null || endDate == null) {
            throw new IllegalArgumentException("startDate và endDate là bắt buộc");
        }
        String sql = "SELECT COUNT(DISTINCT b.tblCustomerId) AS customerCount FROM tblBill b " +
                "WHERE b.paymentTime BETWEEN ? AND ?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, startDate);
            ps.setTimestamp(2, endDate);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("customerCount");
                }
            }
        }
        return 0;
    }
}
