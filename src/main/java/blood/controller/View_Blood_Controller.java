package blood.controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import blood.db.Provider;

@WebServlet("/blood.controller.View_Blood_Controller")
public class View_Blood_Controller extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Map<String, Object>> bloodList = new ArrayList<>();

        try {
            Connection con = Provider.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM blood_inventory ORDER BY blood_group");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> bloodData = new HashMap<>();
                bloodData.put("id", rs.getInt("id"));
                bloodData.put("blood_group", rs.getString("blood_group"));
                bloodData.put("units_available", rs.getInt("units_available"));
                bloodList.add(bloodData);
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("bloodList", bloodList);
        request.getRequestDispatcher("/view_blood.jsp").forward(request, response);
    }
}
