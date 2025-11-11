package dao;

import model.Bill;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * DAO class cho Bill (Hóa đơn)
 * Kế thừa từ lớp DAO base
 */
public class BillDAO extends DAO {

    public BillDAO() {
        super();
    }

    public List<Bill> getBillList(Integer customerId, Timestamp startDate, Timestamp endDate) throws SQLException {
        if (customerId == null || startDate == null || endDate == null) {
            throw new IllegalArgumentException("customerId, startDate, endDate are required");
        }
        List<Bill> billList = new ArrayList<>();

        StringBuilder sql = new StringBuilder("SELECT " +
                "    b.id, " +
                "    b.totalPrice, " +
                "    b.paymentTime, " +
                "    b.note, " +
                "    b.tblCustomerId, " +
                "    cm.name AS customerName, " +
                "    cm.phone AS customerPhone, " +
                "    b.tblSellerId, " +
                "    sm.name AS sellerName " +
                "FROM tblBill b " +
                "LEFT JOIN tblMember cm ON b.tblCustomerId = cm.id " +
                "LEFT JOIN tblMember sm ON b.tblSellerId = sm.id " +
                "WHERE b.tblCustomerId = ? " +
                "  AND b.paymentTime BETWEEN ? AND ? " +
                "ORDER BY b.paymentTime DESC");

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            ps.setInt(1, customerId);
            ps.setTimestamp(2, startDate);
            ps.setTimestamp(3, endDate);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Bill bill = new Bill();
                    bill.setId(rs.getString("id"));
                    bill.setTotalPrice(rs.getFloat("totalPrice"));
                    bill.setPaymentTime(rs.getTimestamp("paymentTime"));
                    bill.setNote(rs.getString("note"));

                    int rawCustomerId = rs.getInt("tblCustomerId");
                    if (!rs.wasNull()) {
                        bill.setCustomerId(rawCustomerId);
                    }
                    bill.setCustomerName(rs.getString("customerName"));
                    bill.setCustomerPhone(rs.getString("customerPhone"));

                    int rawSellerId = rs.getInt("tblSellerId");
                    if (!rs.wasNull()) {
                        bill.setSellerId(rawSellerId);
                    }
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
                "    b.tblCustomerId, " +
                "    cm.name AS customerName, " +
                "    cm.phone AS customerPhone, " +
                "    b.tblSellerId, " +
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

                    int rawCustomerId = rs.getInt("tblCustomerId");
                    if (!rs.wasNull()) {
                        bill.setCustomerId(rawCustomerId);
                    }
                    bill.setCustomerName(rs.getString("customerName"));
                    bill.setCustomerPhone(rs.getString("customerPhone"));

                    int rawSellerId = rs.getInt("tblSellerId");
                    if (!rs.wasNull()) {
                        bill.setSellerId(rawSellerId);
                    }
                    bill.setSellerName(rs.getString("sellerName"));
                }
            }
        }

        return bill;
    }

    public float calculateTotalRevenueByCustomer(Integer customerId, Timestamp startDate, Timestamp endDate) throws SQLException {
        if (customerId == null || startDate == null || endDate == null) {
            throw new IllegalArgumentException("customerId, startDate, endDate are required");
        }
        String sql = "SELECT COALESCE(SUM(totalPrice), 0) AS totalRevenue " +
                "FROM tblBill WHERE tblCustomerId = ? AND paymentTime BETWEEN ? AND ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            ps.setTimestamp(2, startDate);
            ps.setTimestamp(3, endDate);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getFloat("totalRevenue");
                }
            }
        }
        return 0f;
    }

    public List<Map<String, Object>> getOrderItemsByBill(String billId) throws SQLException {
        List<Map<String, Object>> items = new ArrayList<>();

        String sql = "SELECT itemName, quantity, unitPrice, note, itemType FROM ( " +
                "SELECT f.name AS itemName, fod.quantity, fod.unitPrice, fod.note, 'FOOD' AS itemType " +
                "FROM tblBill b " +
                "JOIN tblFoodOrderDetail fod ON b.tblFoodOrderId = fod.tblFoodOrderId " +
                "JOIN tblFood f ON fod.tblFoodId = f.id " +
                "WHERE b.id = ? " +
                "UNION ALL " +
                "SELECT c.name AS itemName, cod.quantity, cod.unitPrice, cod.note, 'COMBO' AS itemType " +
                "FROM tblBill b " +
                "JOIN tblComboOrderDetail cod ON b.tblFoodOrderId = cod.tblFoodOrderId " +
                "JOIN tblCombo c ON cod.tblComboId = c.id " +
                "WHERE b.id = ? " +
                ") AS items " +
                "ORDER BY itemType, itemName";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, billId);
            ps.setString(2, billId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> item = new HashMap<>();
                    item.put("name", rs.getString("itemName"));
                    item.put("quantity", rs.getInt("quantity"));
                    item.put("unitPrice", rs.getFloat("unitPrice"));
                    item.put("note", rs.getString("note"));
                    item.put("type", rs.getString("itemType"));
                    items.add(item);
                }
            }
        }

        return items;
    }
}

