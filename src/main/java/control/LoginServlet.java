package control;

import dao.UserDAO;

import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;


@WebServlet("/login")

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String user = request.getParameter("user");
        String pass = request.getParameter("pass");
        
        UserDAO dao = new UserDAO();
        User a = dao.login(user, pass); 

        if (a == null) {
            // 3a. Đăng nhập thất bại
            request.setAttribute("mess", "Sai tên đăng nhập hoặc mật khẩu!");
            // Trả về trang login.jsp để hiện lỗi
            request.getRequestDispatcher("frontend/pages/login.jsp").forward(request, response);
        } else {
            // 3b. Đăng nhập thành công
            HttpSession session = request.getSession();
            session.setAttribute("acc", a);
            session.setMaxInactiveInterval(60 * 60 * 24); 
            
            // Chuyển hướng về trang chủ
            response.sendRedirect("home");
        }
    }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    	 req.getRequestDispatcher("frontend/pages/login.jsp").forward(req, resp);
    }
}
       
    
