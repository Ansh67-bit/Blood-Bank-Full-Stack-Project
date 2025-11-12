package blood.controller;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import blood.db.Provider;

@WebServlet("/blood.controller.Add_Blood")
public class Add_Blood extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String bloodGroup = request.getParameter("blood_group");
        int units = Integer.parseInt(request.getParameter("units"));

        try {
            Connection con = Provider.getConnection();

            // First check if blood group already exists
            String checkSql = "SELECT units_available FROM blood_inventory WHERE blood_group = ?";
            PreparedStatement checkStmt = con.prepareStatement(checkSql);
            checkStmt.setString(1, bloodGroup);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                // If exists, update the unit
                int currentUnits = rs.getInt("units_available");
                int newUnits = currentUnits + units;

                String updateSql = "UPDATE blood_inventory SET units_available = ? WHERE blood_group = ?";
                PreparedStatement updateStmt = con.prepareStatement(updateSql);
                updateStmt.setInt(1, newUnits);
                updateStmt.setString(2, bloodGroup);
                updateStmt.executeUpdate();
                updateStmt.close();
            } else {
                // If not exists, insert new row
                String insertSql = "INSERT INTO blood_inventory (blood_group, units_available) VALUES (?, ?)";
                PreparedStatement insertStmt = con.prepareStatement(insertSql);
                insertStmt.setString(1, bloodGroup);
                insertStmt.setInt(2, units);
                insertStmt.executeUpdate();
                insertStmt.close();
            }

            rs.close();
            checkStmt.close();
            con.close();

            response.sendRedirect("add_blood.jsp?msg=success");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("add_blood.jsp?msg=error");
        }
    }
}
