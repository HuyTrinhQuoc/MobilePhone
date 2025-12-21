package control;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import dao.ProductDAO;
import entity.Product;

/**
 * Servlet implementation class Product_detail_Servlet
 */
@WebServlet("/product_detail")
public class Product_detail_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public Product_detail_Servlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String idStr = request.getParameter("pid");

		try {
			int id = Integer.parseInt(idStr);
			ProductDAO dao = new ProductDAO();
			Product p = dao.getProductById(id);
			request.setAttribute("detail", p);
			request.getRequestDispatcher("frontend/pages/product_detail.jsp").forward(request, response);

		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("home");
		}

	}

}
