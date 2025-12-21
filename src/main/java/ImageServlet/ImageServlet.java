package ImageServlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import dao.ImageDAO;
import entity.Image;

@WebServlet("/image")
public class ImageServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if(idStr == null) return;
        
        int imgId = Integer.parseInt(idStr);
        ImageDAO dao = new ImageDAO();
      
        Image img = dao.getImageById(imgId); 
        
        if(img != null && img.getData() != null) {
            response.setContentType("image/" + img.getFileType()); 
            response.getOutputStream().write(img.getData());
        }
    }
}
