package util;

import java.sql.Connection;
import java.sql.SQLException;

// Lớp này dùng để test kết nối từ bên ngoài lớp DBUtil
public class TestDBConnection {

    public static void main(String[] args) {
        // Sử dụng try-with-resources để đảm bảo kết nối được đóng tự động
        try (Connection conn = DBUtil.getConnection()) {
            if (conn != null && !conn.isClosed()) {
                System.out.println("✅ Kết nối Database thành công!");
                // Thêm một câu lệnh kiểm tra đơn giản
                System.out.println("Database metadata: " + conn.getMetaData().getDatabaseProductName());
            } else {
                System.out.println("❌ Kết nối Database thất bại hoặc đã đóng.");
            }
        } catch (SQLException e) {
            System.err.println("❌ Lỗi kết nối SQL! Vui lòng kiểm tra:");
            System.err.println("1. MySQL Server có đang chạy không.");
            System.err.println("2. URL, Username, và Password trong DBUtil có chính xác không.");
            System.err.println("Chi tiết lỗi:");
        } catch (Exception e) {
            System.err.println("❌ Lỗi chung xảy ra: " + e.getMessage());
        }
    }
}