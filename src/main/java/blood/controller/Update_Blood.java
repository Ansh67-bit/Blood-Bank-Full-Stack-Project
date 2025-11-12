package blood.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import blood.db.Provider;

@WebServlet("/blood.controller.Update_Blood")
public class Update_Blood extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String bloodGroup = request.getParameter("blood_group");
        int units = Integer.parseInt(request.getParameter("units"));

        try {
            Connection con = Provider.getConnection();
            PreparedStatement ps = con.prepareStatement("UPDATE blood_inventory SET blood_group = ?, units_available = ? WHERE id = ?");
            ps.setString(1, bloodGroup);
            ps.setInt(2, units);
            ps.setInt(3, id);
            ps.executeUpdate();

            con.close();
            response.sendRedirect("manage_blood.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manage_blood.jsp?msg=error");
        }
    }
}
