package webapp.md4_ss02_ex02;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
@WebServlet(name = "index", value = "/index")
public class CheckAgeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int age = Integer.parseInt(req.getParameter("age"));
       req.setAttribute("age", age);
       RequestDispatcher rd = req.getRequestDispatcher("index.jsp");
       rd.forward(req, resp);
    }
}
