package dao;

import model.Bill;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO class cho Bill (Hóa đơn)
 * Kế thừa từ lớp DAO base
 */
public class BillDAO extends DAO {

    public BillDAO() {
        super();
    }

    /**
     * Lấy danh sách hóa đơn của một khách hàng cụ thể
     *
     * @param customerId ID của khách hàng
     * @return List của Bill
     * @throws SQLException
     */
    public List<Bill> getBillList(Integer customerId) throws SQLException {
        List<Bill> billList = new ArrayList<>();

        String sql = "SELECT " +
                "    b.id, " +
                "    b.totalPrice, " +
                "    b.paymentTime, " +
                "    b.note, " +
                "    b.tblSellerId, " +
                "    b.tblFoodOrderId, " +
                "    b.tblCustomerId, " +
                "    cm.name AS customerName, " +
                "    sm.name AS sellerName " +
                "FROM tblBill b " +
                "LEFT JOIN tblMember cm ON b.tblCustomerId = cm.id " +
                "LEFT JOIN tblMember sm ON b.tblSellerId = sm.id " +
                "WHERE b.tblCustomerId = ? " +
                "ORDER BY b.paymentTime DESC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, customerId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Bill bill = new Bill();
                    bill.setId(rs.getString("id"));
                    bill.setTotalPrice(rs.getFloat("totalPrice"));
                    bill.setPaymentTime(rs.getTimestamp("paymentTime"));
                    bill.setNote(rs.getString("note"));
                    bill.setSellerId(rs.getInt("tblSellerId"));
                    bill.setFoodOrderId(rs.getInt("tblFoodOrderId"));
                    bill.setCustomerId(rs.getInt("tblCustomerId"));
                    bill.setCustomerName(rs.getString("customerName"));
                    bill.setSellerName(rs.getString("sellerName"));

                    billList.add(bill);
                }
            }
        }

        return billList;
    }

    /**
     * Lấy chi tiết một hóa đơn cụ thể
     *
     * @param billId ID của hóa đơn
     * @return Đối tượng Bill
     * @throws SQLException
     */
    public Bill getBillDetail(String billId) throws SQLException {
        Bill bill = null;

        String sql = "SELECT " +
                "    b.id, " +
                "    b.totalPrice, " +
                "    b.paymentTime, " +
                "    b.note, " +
                "    b.tblSellerId, " +
                "    b.tblFoodOrderId, " +
                "    b.tblCustomerId, " +
                "    cm.name AS customerName, " +
                "    sm.name AS sellerName " +
                "FROM tblBill b " +
                "LEFT JOIN tblMember cm ON b.tblCustomerId = cm.id " +
                "LEFT JOIN tblMember sm ON b.tblSellerId = sm.id " +
                "WHERE b.id = ?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, billId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    bill = new Bill();
                    bill.setId(rs.getString("id"));
                    bill.setTotalPrice(rs.getFloat("totalPrice"));
                    bill.setPaymentTime(rs.getTimestamp("paymentTime"));
                    bill.setNote(rs.getString("note"));
                    bill.setSellerId(rs.getInt("tblSellerId"));
                    bill.setFoodOrderId(rs.getInt("tblFoodOrderId"));
                    bill.setCustomerId(rs.getInt("tblCustomerId"));
                    bill.setCustomerName(rs.getString("customerName"));
                    bill.setSellerName(rs.getString("sellerName"));
                }
            }
        }

        return bill;
    }

    /**
     * Lấy tất cả hóa đơn trong hệ thống
     *
     * @return List của Bill
     * @throws SQLException
     */
    public List<Bill> getAllBills() throws SQLException {
        List<Bill> billList = new ArrayList<>();

        String sql = "SELECT " +
                "    b.id, " +
                "    b.totalPrice, " +
                "    b.paymentTime, " +
                "    b.note, " +
                "    b.tblSellerId, " +
                "    b.tblFoodOrderId, " +
                "    b.tblCustomerId, " +
                "    cm.name AS customerName, " +
                "    sm.name AS sellerName " +
                "FROM tblBill b " +
                "LEFT JOIN tblMember cm ON b.tblCustomerId = cm.id " +
                "LEFT JOIN tblMember sm ON b.tblSellerId = sm.id " +
                "ORDER BY b.paymentTime DESC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Bill bill = new Bill();
                bill.setId(rs.getString("id"));
                bill.setTotalPrice(rs.getFloat("totalPrice"));
                bill.setPaymentTime(rs.getTimestamp("paymentTime"));
                bill.setNote(rs.getString("note"));
                bill.setSellerId(rs.getInt("tblSellerId"));
                bill.setFoodOrderId(rs.getInt("tblFoodOrderId"));
                bill.setCustomerId(rs.getInt("tblCustomerId"));
                bill.setCustomerName(rs.getString("customerName"));
                bill.setSellerName(rs.getString("sellerName"));

                billList.add(bill);
            }
        }

        return billList;
    }
}
