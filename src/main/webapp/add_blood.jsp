<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Add Blood Stock</title>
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

    <script>
        function showAlert(message) {
            alert(message);
        }
    </script>
</head>
<body>

<%-- Success message alert --%>
<%
    String msg = request.getParameter("msg");
    if ("success".equals(msg)) {
%>
    <script>
        showAlert("Blood added successfully!");
    </script>
<%
    }
%>

<div class="limiter">
    <div class="container-table100">
        <div class="wrap-table100 p-t-50">
            <div class="container">
                <h3 class="text-center mb-4">Add Blood Information</h3>
                <form action="blood.controller.Add_Blood" method="post" class="w-50 mx-auto">
                    <div class="form-group">
                        <label for="blood_group">Blood Group:</label>
                        <select name="blood_group" id="blood_group" class="form-control" required>
                            <option value="">Select</option>
                            <option value="A+">A+</option>
                            <option value="A-">A-</option>
                            <option value="B+">B+</option>
                            <option value="B-">B-</option>
                            <option value="O+">O+</option>
                            <option value="O-">O-</option>
                            <option value="AB+">AB+</option>
                            <option value="AB-">AB-</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="units">Units Available:</label>
                        <input type="number" name="units" id="units" min="1" class="form-control" required>
                    </div>

                    <div class="form-group text-center mt-4">
                        <input type="submit" value="Add Blood" class="btn btn-primary">
                    </div>
                    <div class="form-group text-center mt-4">
                       <a href="adminWelcome.jsp"><input type="button" value="Home" class="btn btn-primary"></a> 
                    </div>
                </form>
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
