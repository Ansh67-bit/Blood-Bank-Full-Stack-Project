package blood.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import blood.db.Provider;

@WebServlet("/blood.controller.Delete_Blood")
public class Delete_Blood extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));

        try {
            Connection con = Provider.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM blood_inventory WHERE id = ?");
            ps.setInt(1, id);
            ps.executeUpdate();
            con.close();

            response.sendRedirect("manage_blood.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manage_blood.jsp?msg=error");
        }
    }
}
