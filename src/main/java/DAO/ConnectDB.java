package DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectDB {
    

    private static final String URL = "jdbc:mysql://localhost:3306/mobile_bd?useSSL=false"; 
    private static final String USER = "root";
    private static final String PASSWORD = ""; 

    public static Connection getConnection() {
        Connection conn = null;
        try {
 
            Class.forName("com.mysql.cj.jdbc.Driver"); 

            conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Kết nối MySQL thành công!");

        } catch (ClassNotFoundException e) {
            System.out.println("Thiếu thư viện JDBC MySQL!");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Lỗi kết nối: " + e.getMessage());
            e.printStackTrace();
        }
        return conn;
    }

    public static void main(String[] args) {
        getConnection();
    }
}
