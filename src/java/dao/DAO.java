package dao;

import util.DBUtil;
import java.sql.Connection;
import java.sql.SQLException;

public class DAO {
    
    // Constructor đơn giản
    public DAO() {
        // Có thể để trống
    }
    
    // Phương thức cung cấp Connection cho Try-with-resources
    protected Connection getConnection() throws SQLException {
        return DBUtil.getConnection();
    }
}