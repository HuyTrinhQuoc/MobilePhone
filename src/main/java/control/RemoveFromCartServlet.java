package control;

import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Map;

import entity.CartItem;


@WebServlet("/remove-cart")
public class RemoveFromCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("pid");
        
        if (idStr != null) {
            try {
                int pid = Integer.parseInt(idStr);
                HttpSession session = request.getSession();
                Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
                if (cart != null) {
                    cart.remove(pid);                  
                    int totalItems = 0;
                    for (CartItem item : cart.values()) {
                        totalItems += item.getQuantity();
                    }
                    session.setAttribute("totalCartItems", totalItems);                   
                    session.setAttribute("cart", cart);
                }
                
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        

        response.sendRedirect("cart");

    }
}
