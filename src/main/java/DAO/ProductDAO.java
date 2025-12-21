package dao;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import entity.Product;

public class ProductDAO {
	public Product getProductById(int id) {
	    String sql = "select * from Product_1 where product_id = ?";
	    Product p = null;
	    
	    try (Connection conn = ConnectDB.getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql)) {
	         
	        ps.setInt(1, id);
	        try (ResultSet rs = ps.executeQuery()) {
	            if (rs.next()) {
	                p = new Product();
	                p.setProductId(rs.getInt("product_id"));
	                p.setTitle(rs.getString("title"));
	                p.setPrice(rs.getDouble("price"));
	                p.setDescription(rs.getString("description"));
	                p.setType(rs.getString("type"));
	                p.setImgId(rs.getInt("img_id")); 
	              
	            }
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return p;
	}
	
	public List<Product> getTop14Products() {
	    List<Product> list = new ArrayList<>();	    
	    String sql = "select * from Product_1 ORDER BY product_id desc limit 14";	  
	    try (Connection conn = ConnectDB.getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {
	            Product p = new Product();
	            p.setProductId(rs.getInt("product_id"));
	            p.setTitle(rs.getString("title"));
	            p.setPrice(rs.getDouble("price"));
	            p.setDescription(rs.getString("description"));
	            p.setType(rs.getString("type"));
	            p.setImgId(rs.getInt("img_id")); 	            
	            list.add(p);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    
	    return list;
	}
	

	//them san pham voi anh
	public boolean addProductWithImage(Product product, InputStream imageStream, String fileName, String fileType) {
		String sqlImage = "insert into Image (file_name, file_type, description, data) values (?, ?, ?, ?)";
	    String sqlProduct = "insert into Product_1 (title, price, description, type, pdQuantity, added_by_user, img_id) values (?, ?, ?, ?, ?, ?, ?)";
	    
	    Connection conn = null;
	    PreparedStatement psImage = null;
	    PreparedStatement psProduct = null;
	    ResultSet rs = null;
	    
	    try {
	        conn = new ConnectDB().getConnection();	
	        conn.setAutoCommit(false); 
	      
	        psImage = conn.prepareStatement(sqlImage, Statement.RETURN_GENERATED_KEYS); 
	        psImage.setString(1, fileName);
	        psImage.setString(2, fileType);
	        psImage.setString(3, product.getTitle());
	        
	        if (imageStream != null) {
	            psImage.setBlob(4, imageStream);
	        } else {
	            psImage.setNull(4, java.sql.Types.BLOB);
	        }
	        
	        int rowImg = psImage.executeUpdate();
	        
	        int generatedImgId = 0;
	        if (rowImg > 0) {
	            rs = psImage.getGeneratedKeys();
	            if (rs.next()) {
	                generatedImgId = rs.getInt(1); 
	            }
	        }

	        if (generatedImgId > 0) {
	            psProduct = conn.prepareStatement(sqlProduct);
	            psProduct.setString(1, product.getTitle());
	            psProduct.setDouble(2, product.getPrice());
	            psProduct.setString(3, product.getDescription());
	            psProduct.setString(4, product.getType());
	            psProduct.setInt(5, product.getPdQuantity());
	            psProduct.setInt(6, product.getAddedByUser()); 	         
	            psProduct.setInt(7, generatedImgId); 	            
	            psProduct.executeUpdate();
	            
	            conn.commit();
	            return true;
	        } else {
	            conn.rollback();
	            return false;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	        try {
	            if (conn != null) conn.rollback(); 
	        } catch (SQLException ex) {
	            ex.printStackTrace();
	        }
	        return false;
	    } finally {	      
	    }
	}
	public static void main(String[] args) {
		ProductDAO dao = new ProductDAO();
		System.out.println(dao.getTop14Products());
	}
}
