<%@ page import="java.sql.*, blood.db.Provider" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    String group = "";
    int units = 0;

    try {
        Connection con = Provider.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM blood_inventory WHERE id = ?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            group = rs.getString("blood_group");
            units = rs.getInt("units_available");
        }

        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Edit Blood</title>

    <!-- Theme and Bootstrap styles -->
    <link rel="icon" type="image/png" href="images/icons/favicon.ico"/>
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/bootstrap/css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="viewBB/fonts/font-awesome-4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/animate/animate.css">
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/select2/select2.min.css">
    <link rel="stylesheet" type="text/css" href="viewBB/vendor/perfect-scrollbar/perfect-scrollbar.css">
    <link rel="stylesheet" type="text/css" href="viewBB/css/util.css">
    <link rel="stylesheet" type="text/css" href="viewBB/css/main.css">

    <!-- Custom CSS for styling the form and background -->
    <style>
        body {
            background-color: #f8f9fa; /* Light background color for the whole page */
        }
        .form-container {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            max-width: 600px;
            margin: 0 auto;
        }
        .form-container h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .form-container input[type="submit"] {
            width: 100%;
            padding: 10px;
            background-color: #007bff;
            border: none;
            color: white;
            border-radius: 5px;
            cursor: pointer;
        }
        .form-container input[type="submit"]:hover {
            background-color: #0056b3;
        }
        .btn-back {
    width: 200px; /* Fixed width of 200px */
    margin: 20px auto; /* Center the button horizontally */
    padding: 10px 0; /* Vertical padding */
    background-color: #6c757d;
    color: white;
    text-decoration: none;
    border-radius: 5px;
    display: block;
    text-align: center;
    font-size: 14px; /* Smaller text size */
}

.btn-back:hover {
    background-color: #5a6268;
}
    </style>
</head>
<body>

<!-- Container for the form -->
<div class="limiter">
    <div class="container-table100">
        <div class="wrap-table100">
            <div class="table100">

                <!-- Edit Blood Form -->
                <div class="form-container">
                    <h2>Edit Blood Record</h2>
                    <form action="blood.controller.Update_Blood" method="post">
                        <input type="hidden" name="id" value="<%= id %>">
                        <div class="form-group">
                            <label for="blood_group">Blood Group:</label>
                            <input type="text" id="blood_group" name="blood_group" value="<%= group %>" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label for="units">Units Available:</label>
                            <input type="number" id="units" name="units" value="<%= units %>" class="form-control" required>
                        </div>
                        <input type="submit" value="Update">
                    </form>
                </div>

                <!-- Back Button to Admin Dashboard -->
                <a href="adminWelcome.jsp" class="btn-back">Back to Admin Dashboard</a>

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
