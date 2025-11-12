<%@ page import="java.sql.*, blood.db.Provider" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>View Blood Inventory</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!--===============================================================================================-->
    <link rel="icon" type="image/png" href="images/icons/favicon.ico"/>
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/bootstrap/css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="viewBB/fonts/font-awesome-4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/animate/animate.css">
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/select2/select2.min.css">
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/perfect-scrollbar/perfect-scrollbar.css">
    <link rel="stylesheet" type="text/css" href="viewBB/css/util.css">
    <link rel="stylesheet" type="text/css" href="viewBB/css/main.css">
    <!--===============================================================================================-->
</head>
<body>

<div class="limiter">
    <div class="container-table100">
        <div class="wrap-table100">
            <div class="table100">
                <table>
                    <thead>
                        <tr class="table100-head">
                            <th class="column1">Blood Group</th>
                            <th class="column2">Units Available</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        try {
                            Connection con = Provider.getConnection();
                            String sql = "SELECT * FROM blood_inventory ORDER BY blood_group";
                            PreparedStatement ps = con.prepareStatement(sql);
                            ResultSet rs = ps.executeQuery();

                            while (rs.next()) {
                                String group = rs.getString("blood_group");
                                int units = rs.getInt("units_available");
                    %>
                                <tr>
                                    <td class="column1"><%= group %></td>
                                    <td class="column2"><%= units %></td>
                                </tr>
                    <%
                            }
                            con.close();
                        } catch (Exception e) {
                            out.println("<tr><td colspan='2'>Error: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!--===============================================================================================-->
<script src="viewBB/vendor/jquery/jquery-3.2.1.min.js"></script>
<script src="viewBB/vendor/bootstrap/js/popper.js"></script>
<script src="viewBB/vendor/bootstrap/js/bootstrap.min.js"></script>
<script src="viewBB/vendor/select2/select2.min.js"></script>
<script src="viewBB/js/main.js"></script>
<!--===============================================================================================-->

</body>
</html>
