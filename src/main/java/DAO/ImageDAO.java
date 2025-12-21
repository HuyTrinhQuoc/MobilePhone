package dao;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import entity.Image;

public class ImageDAO {
	public void saveImageToDB(String fileName, String description, InputStream fileContent) {
	    String sql = "INSERT INTO Image (file_name, file_type, description, data) VALUES (?, ?, ?, ?)";
	    
	    try (Connection conn = new ConnectDB().getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql)) {
	         
	        ps.setString(1, fileName);
	        ps.setString(2, "jpg"); 
	        ps.setString(3, description);
	        
	        if (fileContent != null) {
	            ps.setBinaryStream(4, fileContent); 
	        } else {
	            ps.setNull(4, java.sql.Types.BLOB);
	        }
	        
	        ps.executeUpdate();
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}
	
	
	

	public Image getImageById(int id) {
	    Image img = null;
	    String sql = "SELECT * FROM image WHERE img_id = ?";    
	    try (Connection conn = ConnectDB.getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql)) {	         
	        ps.setInt(1, id);	        
	        try (ResultSet rs = ps.executeQuery()) {
	            if (rs.next()) {
	                img = new Image();
	                img.setImgId(rs.getInt("img_id"));
	                img.setFileName(rs.getString("file_name"));
	                img.setFileType(rs.getString("file_type"));
	                img.setData(rs.getBytes("data"));      
	                // img.setDescription(rs.getString("description")); 
	            }
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    
	    return img; 
	}
	
	public static void main(String[] args) {
		ImageDAO dao = new ImageDAO();
		System.out.println(dao.getImageById(1));
	}
}
