package dao;

import model.Food;
import java.sql.Connection; 
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

// Kế thừa lớp Base DAO
public class FoodDAO extends DAO { 
    
    // Constructor gọi constructor của lớp cha
    public FoodDAO() {
        super();
    }

    public List<Food> getFoodList(String keyword) throws SQLException {
        List<Food> foodList = new ArrayList<>();
        
        String sql = "SELECT id, name, price, image FROM tblFood WHERE LOWER(name) LIKE ?";
        
        // Sử dụng Try-with-resources (TWR): conn và ps sẽ tự động đóng
        try (Connection conn = getConnection(); // Gọi phương thức getConnection() từ lớp cha DAO
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String searchKeyword = "%" + keyword.toLowerCase() + "%";
            ps.setString(1, searchKeyword);
            
            // ResultSet cũng sử dụng TWR
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Food food = new Food();
                    food.setId(rs.getInt("id"));
                    food.setName(rs.getString("name"));
                    food.setPrice(rs.getFloat("price"));
                    food.setImage(rs.getString("image")); 
                    
                    foodList.add(food);
                }
            } // rs tự động đóng
            
        } // conn và ps tự động đóng (KHÔNG CẦN FINALLY)
        
        return foodList;
    }
    
    // Hàm getFoodDetail cũng được sửa tương tự
    public Food getFoodDetail(int foodId) throws SQLException {
        Food food = null;
        String sql = "SELECT id, name, price, description, image FROM tblFood WHERE id = ?";
        
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, foodId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    food = new Food();
                    food.setId(rs.getInt("id"));
                    food.setName(rs.getString("name"));
                    food.setPrice(rs.getFloat("price"));
                    food.setDescription(rs.getString("description"));
                    food.setImage(rs.getString("image"));
                }
            }
        } 
        
        return food;
    }
}