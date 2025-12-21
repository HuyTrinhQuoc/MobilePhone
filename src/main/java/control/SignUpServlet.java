package control;

import dao.UserDAO;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;


@WebServlet("/signup")

public class SignUpServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String user = request.getParameter("user");
        String pass = request.getParameter("pass");
        String email = request.getParameter("email");

        UserDAO dao = new UserDAO();
        
        User a = dao.checkUserExist(user);
        
        if (a == null) {
            dao.signup(user, pass, email);

            request.setAttribute("mess", "Đăng ký thành công! Mời đăng nhập.");
            request.setAttribute("alertType", "success");
            request.getRequestDispatcher("frontend/pages/login.jsp").forward(request, response);
        } else {
            request.setAttribute("mess", "Tên đăng nhập này đã có người dùng!");         
            request.setAttribute("isRegisterError", "true");            
            request.getRequestDispatcher("frontend/pages/login.jsp").forward(request, response);
        }
    }
}
               
