package ImageServlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.io.InputStream;

import dao.ProductDAO;
import entity.Product;


@WebServlet("/addProduct")
@MultipartConfig(maxFileSize = 16177215) // Cho phép upload file (16MB)
public class AddProductServlet extends HttpServlet {
    


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    String title = request.getParameter("title");
	    double price = Double.parseDouble(request.getParameter("price"));
	    String type = request.getParameter("type");

	    Part filePart = request.getPart("imageFile");
	    InputStream inputStream = null;
	    String fileName = "unknown.jpg";
	    String fileType = "jpg"; 

	    if (filePart != null && filePart.getSize() > 0) {
	        inputStream = filePart.getInputStream();
	        fileName = filePart.getSubmittedFileName();
	        
	        int dotIndex = fileName.lastIndexOf('.');
	        if (dotIndex > 0) {
	            fileType = fileName.substring(dotIndex + 1).toLowerCase(); 
	        }
	    }

	    Product p = new Product();
	    p.setTitle(title);
	    p.setPrice(price);
	    p.setType(type);
	    p.setPdQuantity(100);

	    p.setAddedByUser(1);


	    ProductDAO dao = new ProductDAO();
	    
	    boolean result = dao.addProductWithImage(p, inputStream, fileName, fileType); 

	    if(result) {
	        response.sendRedirect("addproduct.html");
	    } else {
	        response.sendRedirect("manager-product?msg=error");
	    }
	}
}
