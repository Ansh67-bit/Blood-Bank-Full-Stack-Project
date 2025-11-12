<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Sign Up</title>

    <!-- Font Icon -->
    <link rel="stylesheet" href="fonts4/material-icon/css/material-design-iconic-font.min.css">

    <!-- Main css -->
    <link rel="stylesheet" href="css4/style.css">
    <style type="text/css">
    body{
    background :url("images/ur.jpg");
    }
    </style>
    
    
    
</head>
<body>

    <div class="main">

        <section class="signup">
    <div class="container">
        <div class="signup-content">
            <form method="post" action="blood.controller.RegisterUser" enctype="multipart/form-data" id="signup-form" class="signup-form">
                <h2 class="form-title">Create account</h2>

                <div class="form-group">
                    <input type="text" class="form-input" name="name" id="name" placeholder="Your Name"/>
                </div>
                <div class="form-group">
                    <input type="number" class="form-input" name="age" id="age" placeholder="Your Age" min="18" max="120"/>
                </div>
                <div class="form-group">
                    <input type="date" class="form-input" name="dateofbirth" id="dateofbirth" placeholder="Date of Birth"/>
                </div>
                <div class="form-group">
                    <input type="text" class="form-input" name="bloodgroup" placeholder="Blood Group"/>
                </div>
                <div class="form-group">
                    Gender:
                    <input type="radio" name="gender" value="Male"/>Male
                    <input type="radio" name="gender" value="FeMale"/>FeMale
                    <input type="radio" name="gender" value="Other"/>Other
                </div>
                <div class="form-group">
                    <input type="text" class="form-input" name="height" placeholder="Your Height"/>
                </div>
                <div class="form-group">
                    <input type="text" class="form-input" name="weight" placeholder="Your Weight"/>
                </div>
                <div class="form-group">
                    Category:
                    <select name="category">
                        <option>Choose Category</option>
                        <option value="Donor">Donor</option>
                        <option value="Receiver">Receiver</option>
                    </select>
                </div>
                <div class="form-group">
                    Marital Status:
                    <input type="radio" name="maritalstatus" value="Yes"/>Yes
                    <input type="radio" name="maritalstatus" value="No"/>No
                </div>
                <div class="form-group">
                    <input type="text" class="form-input" name="pastmedicalissuses" placeholder="Past Medical Issues(if any)"/>
                </div>
                <div class="form-group">
                    <input type="text" class="form-input" name="lastdonationdate" placeholder="Last Donation Date (YYYY-MM-DD)"/>
                </div>
                <div class="form-group">
                    <input type="text" class="form-input" name="contactnumber" placeholder="Contact No"/>
                </div>
                <div class="form-group">
                    <input type="email" class="form-input" name="email" placeholder="Your Email"/>
                </div>
                <div class="form-group">
                    <input type="password" class="form-input" name="password" id="password" placeholder="Password"/>
                    <span toggle="#password" class="zmdi zmdi-eye field-icon toggle-password"></span>
                </div>
                <div class="form-group">
                    <textarea name="address" style="height: 60px;width: 485px;" placeholder="Address"></textarea>
                </div>
                <div class="form-group">
                    Photo:
                    <input type="file" class="form-input" name="photo" placeholder="Your Photo"/>
                </div>
                <div class="form-group">
                    <input type="submit" class="form-submit" value="Sign up"/>
                </div>
            </form>
            <p class="loginhere">
                Have already an account? <a href="userLogin.jsp" class="loginhere-link">Login here</a>
            </p>
        </div>
    </div>
</section>

<!-- JavaScript -->
<script>
document.addEventListener("DOMContentLoaded", function () {
    const ageInput = document.getElementById("age");
    const dobInput = document.getElementById("dateofbirth");

    ageInput.addEventListener("input", function () {
        const age = parseInt(ageInput.value);
        if (!isNaN(age) && age >= 18 && age <= 120) {
            const today = new Date();
            const birthYear = today.getFullYear() - age;
            const dobDate = new Date(birthYear, today.getMonth(), today.getDate());

            const yyyy = dobDate.getFullYear();
            const mm = String(dobDate.getMonth() + 1).padStart(2, '0');
            const dd = String(dobDate.getDate()).padStart(2, '0');
            dobInput.value = `${yyyy}-${mm}-${dd}`;

            const maxDOB = new Date(today.getFullYear() - 18, 11, 31);
            dobInput.max = `${maxDOB.getFullYear()}-12-31`;

            const minDOB = new Date(today.getFullYear() - 120, 0, 1);
            dobInput.min = `${minDOB.getFullYear()}-01-01`;
        } else {
            dobInput.value = '';
            dobInput.removeAttribute('min');
            dobInput.removeAttribute('max');
        }
    });

    document.getElementById("signup-form").addEventListener("submit", function(e) {
        const getVal = name => document.getElementsByName(name)[0]?.value.trim();

        const name = getVal("name");
        const age = getVal("age");
        const dob = getVal("dateofbirth");
        const bloodgroup = getVal("bloodgroup");
        const gender = document.querySelector('input[name="gender"]:checked');
        const height = getVal("height");
        const weight = getVal("weight");
        const category = document.getElementsByName("category")[0].value;
        const maritalstatus = document.querySelector('input[name="maritalstatus"]:checked');
        const pastissues = getVal("pastmedicalissuses");
        const donationdate = getVal("lastdonationdate");
        const contact = getVal("contactnumber");
        const email = getVal("email");
        const password = getVal("password");
        const address = document.getElementsByName("address")[0].value.trim();
        const photo = document.getElementsByName("photo")[0].value;

        const namePattern = /^[A-Za-z ]+$/;
        const numberPattern = /^[0-9]+$/;
        const dobPattern = /^\d{4}-\d{2}-\d{2}$/;
        const bloodPattern = /^(A|B|AB|O)[+-]$/i;
        const phonePattern = /^[0-9]{10}$/;
        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (!namePattern.test(name)) {
            alert("Name must contain only alphabets.");
            e.preventDefault(); return;
        }
        if (!numberPattern.test(age) || age < 18 || age > 120) {
            alert("Please enter a valid age (18-80).");
            e.preventDefault(); return;
        }
        if (!dobPattern.test(dob)) {
            alert("Date of Birth must be in YYYY-MM-DD format.");
            e.preventDefault(); return;
        }
        if (!bloodPattern.test(bloodgroup)) {
            alert("Blood Group must be A+, A-, B+, B-, AB+, AB-, O+, or O-.");
            e.preventDefault(); return;
        }
        if (!gender) {
            alert("Please select your gender.");
            e.preventDefault(); return;
        }
        if (!numberPattern.test(height)) {
            alert("Height must be a number.");
            e.preventDefault(); return;
        }
        if (!numberPattern.test(weight)) {
            alert("Weight must be a number.");
            e.preventDefault(); return;
        }
        if (category === "Choose Category") {
            alert("Please select a category.");
            e.preventDefault(); return;
        }
        if (!maritalstatus) {
            alert("Please select your marital status.");
            e.preventDefault(); return;
        }
        if (donationdate && !dobPattern.test(donationdate)) {
            alert("Last Donation Date must be in YYYY-MM-DD format.");
            e.preventDefault(); return;
        }
        if (!phonePattern.test(contact)) {
            alert("Contact number must be number and exactly 10 digits.");
            e.preventDefault(); return;
        }
        if (!emailPattern.test(email)) {
            alert("Please enter a valid email address.format- @gmail.com");
            e.preventDefault(); return;
        }
        if (password.length < 6) {
            alert("Password must be at least 6 characters.");
            e.preventDefault(); return;
        }
        if (address.length < 5) {
            alert("Please enter your address.");
            e.preventDefault(); return;
        }
        if (photo === "") {
            alert("Please upload a photo.");
            e.preventDefault(); return;
        }
    });
});
</script>


    <!-- JS -->
    <script src="vendor4/jquery/jquery.min.js"></script>
    <script src="js4/main.js"></script>
</body><!-- This templates was made by Colorlib (https://colorlib.com) -->
</html>