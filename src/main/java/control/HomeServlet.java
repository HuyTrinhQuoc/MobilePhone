package control;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import dao.ProductDAO;
import entity.Product;

/**
 * Servlet implementation class HomeServlet
 */
@WebServlet("/home")
public class HomeServlet extends HttpServlet { 
    public HomeServlet() {
        super();    
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		ProductDAO dao = new ProductDAO();
        List<Product> listP = dao.getTop14Products();
        
        // Đẩy dữ liệu sang JSP
        request.setAttribute("listProduct", listP);
		request.getRequestDispatcher("frontend/index.jsp").forward(request, response);
	}


}
