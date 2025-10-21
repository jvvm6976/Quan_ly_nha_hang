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
        List<CustomerStatistics> customerList = new ArrayList<>();

        String sql = "SELECT " +
                "    c.tblMemberId AS customerId, " +
                "    m.name AS customerName, " +
                "    m.phone, " +
                "    m.email, " +
                "    COUNT(DISTINCT b.id) AS totalOrders, " +
                "    COALESCE(SUM(b.totalPrice), 0) AS totalRevenue " +
                "FROM tblCustomer c " +
                "INNER JOIN tblMember m ON c.tblMemberId = m.id " +
                "LEFT JOIN tblBill b ON c.tblMemberId = b.tblCustomerId " +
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
                    stat.setCustomerId(rs.getInt("customerId"));
                    stat.setCustomerName(rs.getString("customerName"));
                    stat.setPhone(rs.getString("phone"));
                    stat.setEmail(rs.getString("email"));
                    stat.setTotalOrders(rs.getInt("totalOrders"));
                    stat.setTotalRevenue(rs.getFloat("totalRevenue"));

                    customerList.add(stat);
                }
            }
        }

        return customerList;
    }

    /**
     * Lấy tất cả khách hàng theo doanh thu (không lọc thời gian)
     *
     * @return List của CustomerStatistics
     * @throws SQLException
     */
    public List<CustomerStatistics> getAllCustomers() throws SQLException {
        List<CustomerStatistics> customerList = new ArrayList<>();

        String sql = "SELECT " +
                "    c.tblMemberId AS customerId, " +
                "    m.name AS customerName, " +
                "    m.phone, " +
                "    m.email, " +
                "    COUNT(DISTINCT b.id) AS totalOrders, " +
                "    COALESCE(SUM(b.totalPrice), 0) AS totalRevenue " +
                "FROM tblCustomer c " +
                "INNER JOIN tblMember m ON c.tblMemberId = m.id " +
                "LEFT JOIN tblBill b ON c.tblMemberId = b.tblCustomerId " +
                "GROUP BY c.tblMemberId, m.name, m.phone, m.email " +
                "ORDER BY totalRevenue DESC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                CustomerStatistics stat = new CustomerStatistics();
                stat.setCustomerId(rs.getInt("customerId"));
                stat.setCustomerName(rs.getString("customerName"));
                stat.setPhone(rs.getString("phone"));
                stat.setEmail(rs.getString("email"));
                stat.setTotalOrders(rs.getInt("totalOrders"));
                stat.setTotalRevenue(rs.getFloat("totalRevenue"));

                customerList.add(stat);
            }
        }

        return customerList;
    }
}
