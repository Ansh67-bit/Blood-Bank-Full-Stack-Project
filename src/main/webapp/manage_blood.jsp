<%@ page import="java.sql.*, blood.db.Provider" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Manage Blood Inventory</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Theme and Bootstrap styles -->
    <link rel="icon" type="image/png" href="images/icons/favicon.ico"/>
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/bootstrap/css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="viewBB/fonts/font-awesome-4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/animate/animate.css">
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/select2/select2.min.css">
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/perfect-scrollbar/perfect-scrollbar.css">
    <link rel="stylesheet" type="text/css" href="viewBB/css/util.css">
    <link rel="stylesheet" type="text/css" href="viewBB/css/main.css">
    
    <!-- Custom CSS to ensure white background for the table and constant row color -->
    <style>
        table {
            background-color: white; /* Set table background to white */
            border-collapse: collapse;
        }
        th, td {
            padding: 15px;
            text-align: left;
            border: 1px solid #ddd;
        }
        th {
            background-color: #f8f9fa; /* Light gray header */
        }
        tr {
            background-color: white; /* Constant white background for all rows */
        }
        tr:nth-child(even) {
            background-color: #f2f2f2; /* Light gray for even rows */
        }
        tr:hover {
            background-color: transparent; /* Disable hover effect */
        }
    </style>
</head>
<body>

<div class="limiter">
    <div class="container-table100">
        <div class="wrap-table100">
            <div class="table100">
                <h2 class="text-center mb-4">Manage Blood Inventory</h2>
                
                <!-- Back Button -->
                <div class="text-center mb-4">
                    <a href="adminWelcome.jsp" class="btn btn-secondary">Back to Admin Dashboard</a>
                </div>

                <!-- Table for Blood Inventory -->
                <table class="table table-bordered">
                    <thead class="thead-dark">
                        <tr>
                            <th>ID</th>
                            <th>Blood Group</th>
                            <th>Units Available</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            try {
                                Connection con = Provider.getConnection();
                                String sql = "SELECT * FROM blood_inventory ORDER BY id";
                                PreparedStatement ps = con.prepareStatement(sql);
                                ResultSet rs = ps.executeQuery();

                                while (rs.next()) {
                                    int id = rs.getInt("id");
                                    String group = rs.getString("blood_group");
                                    int units = rs.getInt("units_available");
                        %>
                                    <tr>
                                        <td><%= id %></td>
                                        <td><%= group %></td>
                                        <td><%= units %></td>
                                        <td>
                                            <a href="Edit_Blood.jsp?id=<%= id %>" class="btn btn-warning btn-sm">Edit</a>
                                            <a href="blood.controller.Delete_Blood?id=<%= id %>" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure?')">Delete</a>
                                        </td>
                                    </tr>
                        <%
                                }
                                con.close();
                            } catch (Exception e) {
                                out.println("Error: " + e);
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Scripts -->
<script src="viewBB/vendor/jquery/jquery-3.2.1.min.js"></script>
<script src="viewBB/vendor/bootstrap/js/popper.js"></script>
<script src="viewBB/vendor/bootstrap/js/bootstrap.min.js"></script>
<script src="viewBB/vendor/select2/select2.min.js"></script>
<script src="viewBB/js/main.js"></script>

</body>
</html>
