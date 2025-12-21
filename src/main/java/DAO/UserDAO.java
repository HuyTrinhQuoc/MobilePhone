package dao;


import entity.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    // Hàm kiểm tra đăng nhập
    public User login(String user, String pass) {
        // SQL query: Tìm user có username và password khớp với dữ liệu nhập vào
        String query = "SELECT * FROM User_1 WHERE username = ? AND password = ?";
        
        try {
            conn = new ConnectDB().getConnection(); // Mở kết nối
            ps = conn.prepareStatement(query);
            ps.setString(1, user);
            ps.setString(2, pass);
            rs = ps.executeQuery();
            
            // Nếu tìm thấy kết quả
            while (rs.next()) {
                return new User(
                    rs.getInt("user_id"),
                    rs.getString("username"),
                    rs.getString("password"),
                    rs.getString("email"),
                    rs.getTimestamp("create_date")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    
    
 // Thêm các hàm này vào trong class UserDAO

    // 1. Kiểm tra username đã tồn tại chưa
    public User checkUserExist(String user) {
        String query = "SELECT * FROM User_1 WHERE username = ?";
        try {
            conn = new ConnectDB().getConnection();
            ps = conn.prepareStatement(query);
            ps.setString(1, user);
            rs = ps.executeQuery();
            while (rs.next()) {
                return new User(
                    rs.getInt("user_id"),
                    rs.getString("username"),
                    rs.getString("password"),
                    rs.getString("email"),
                    rs.getTimestamp("create_date")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // Trả về null nghĩa là chưa tồn tại (đăng ký được)
    }

    // 2. Thêm tài khoản mới
    public void signup(String user, String pass, String email) {
        String query = "INSERT INTO User_1 (username, password, email) VALUES (?, ?, ?)";
        try {
            conn = new ConnectDB().getConnection();
            ps = conn.prepareStatement(query);
            ps.setString(1, user);
            ps.setString(2, pass);
            ps.setString(3, email);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 3. Gán quyền cho user (Mặc định Role ID = 2 là Customer)
    public void addRole(int userId, int roleId) {
        String query = "INSERT INTO Role_User (user_id, role_id, status) VALUES (?, ?, 'Active')";
        try {
            conn = new ConnectDB().getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(1, userId);
            ps.setInt(2, roleId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    // Main test thử xem DAO chạy đúng không
    public static void main(String[] args) {
        UserDAO dao = new UserDAO();
        User u = dao.login("admin", "123456");
        System.out.println(u); // Nếu in ra object User là thành công, null là thất bại
    }
}