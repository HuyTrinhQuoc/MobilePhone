package control;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

import dao.ProductDAO;
import entity.CartItem;
import entity.Product;
@WebServlet("/add-to-cart")
public class AddToCartServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("pid");
        String qtyStr = request.getParameter("quantity");
        
        try {
            int pid = Integer.parseInt(idStr);
            int quantity = Integer.parseInt(qtyStr);

            HttpSession session = request.getSession();
            Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");

            if (cart == null) {
                cart = new HashMap<>();
            }

            if (cart.containsKey(pid)) {
                CartItem item = cart.get(pid);
                item.setQuantity(item.getQuantity() + quantity);
            } else {
                // Sản phẩm chưa có -> Thêm mới
                ProductDAO dao = new ProductDAO();
                Product p = dao.getProductById(pid);
                
                if (p != null) {      
                    CartItem newItem = new CartItem(p, quantity);           
                    cart.put(pid, newItem);
                }
            }

            session.setAttribute("cart", cart);
  
            int totalItems = 0;
            for (CartItem item : cart.values()) {
                totalItems += item.getQuantity();
            }
            session.setAttribute("totalCartItems", totalItems);
            session.setAttribute("totalProduct", cart.size());

        
            response.setContentType("text/plain");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write(String.valueOf(totalItems));
            
        } catch (NumberFormatException e) { 
            e.printStackTrace();
        }
    }
}