
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.PreparedStatement;

@WebServlet("/regForm")
public class regForm extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("n");
        String Email = request.getParameter("e");
        String Password = request.getParameter("p");
        String Gender = request.getParameter("g");
        String city = request.getParameter("city");

        String query = "insert into reg values(?,?,?,?,?)";

        try {
            Class.forName("org.mariadb.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mariadb://localhost:3307/jdbc", "root", "");

            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, name);
            ps.setString(2, Email);
            ps.setString(3, Password);
            ps.setString(4, Gender);
            ps.setString(5, city);

            int x = ps.executeUpdate();

            ps.close();
            con.close();

            if (x > 0) {
               
                response.sendRedirect("register.jsp");
            }

        } catch (Exception e) {
            response.getWriter().print(e.getMessage());
        }
    }
}