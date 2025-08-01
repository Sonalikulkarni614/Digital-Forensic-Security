<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>User Register...</title>
  <meta charset="utf-8" />
  <style>
    body {
      margin: 0;
      font-family: 'Segoe UI', sans-serif;
      background-color: #f4f6f8;
      color: #333;
    }

    .header {
      background-color: #2c3e50;
      padding: 20px;
      color: white;
      text-align: center;
    }

    .header h1 {
      font-size: 20px;
      margin: 0;
      line-height: 1.5;
    }

    .nav {
      background-color: #34495e;
      padding: 12px;
      text-align: center;
    }

    .nav a {
      color: #fff;
      margin: 0 15px;
      text-decoration: none;
      font-weight: bold;
    }

    .nav a:hover {
      text-decoration: underline;
    }

    .container {
      max-width: 800px;
      margin: 40px auto;
      background-color: #fff;
      border-radius: 8px;
      padding: 30px;
      box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }

    h2 {
      color: #2980b9;
      text-align: center;
      margin-bottom: 20px;
    }

    form label {
      font-weight: 500;
    }

    form input[type="text"],
    form input[type="password"],
    form input[type="file"],
    form input[type="email"],
    form input[type="date"],
    form textarea,
    form select {
      width: 100%;
      padding: 10px;
      margin-top: 6px;
      margin-bottom: 20px;
      border: 1px solid #ccc;
      border-radius: 5px;
      font-size: 14px;
    }

    .form-actions {
      text-align: center;
    }

    .form-actions input {
      width: 200px;
      padding: 12px;
      background-color: #27ae60;
      color: white;
      font-size: 16px;
      font-weight: bold;
      border: none;
      border-radius: 10px;
      cursor: pointer;
    }

    .form-actions input:hover {
      background-color: #219150;
    }

    .back-link {
      text-align: right;
      margin-top: 10px;
    }

    .back-link a {
      text-decoration: none;
      color: #2980b9;
      font-weight: bold;
    }

    .sidebar {
      max-width: 800px;
      margin: 20px auto;
      text-align: center;
    }

    .sidebar a {
      display: inline-block;
      margin: 0 10px;
      text-decoration: none;
      color: #34495e;
      font-weight: bold;
    }

    .footer {
      text-align: center;
      padding: 20px;
      color: #888;
      font-size: 13px;
    }

    .required-note {
      font-size: 13px;
      color: #e74c3c;
      margin-bottom: 10px;
    }
  </style>

  <script type="text/javascript">
    function valid() {
      const form = document.s;
      if (form.userid.value.trim() === "") {
        alert("Please enter User Name");
        form.userid.focus(); return false;
      }

      if (form.pass.value.trim() === "") {
        alert("Please enter Password");
        form.pass.focus(); return false;
      }

      const email = form.email.value.trim();
      if (email === "" || !email.includes("@") || !email.includes(".")) {
        alert("Please enter a valid Email address");
        form.email.focus(); return false;
      }

      const mobile = form.mobile.value.trim();
      if (mobile === "" || mobile.length !== 10 || isNaN(mobile)) {
        alert("Please enter a valid 10-digit Mobile number");
        form.mobile.focus(); return false;
      }

      if (form.pic.value.trim() === "") {
        alert("Please upload a Profile picture");
        form.pic.focus(); return false;
      }

      if (form.dob.value.trim() === "") {
        alert("Please enter your Date of Birth");
        form.dob.focus(); return false;
      }

      if (form.address.value.trim() === "") {
        alert("Please enter your Address");
        form.address.focus(); return false;
      }

      if (form.gender.value === "--Select--") {
        alert("Please select your Gender");
        form.gender.focus(); return false;
      }

      return true;
    }
  </script>
</head>

<body>
  <div class="header">
    <h1>Improving Digital Forensic Security A Secure Storage Model With Authentication and Optimal Key Generation Based Encryption</h1>
  </div>

  <div class="nav">
    <a href="index.html">Home Page</a>
    <a href="A_Login.jsp">Admin</a>
    <a href="U_Login.jsp">User</a>
    <a href="U_Register.jsp">Register</a>
  </div>

  <div class="container">
    <h2>User Registration</h2>
    <div class="required-note">(*) All fields are required</div>

    <form name="s" action="U_RegIns.jsp" method="post" enctype="multipart/form-data" onsubmit="return valid();">
      <label>User Name *</label>
      <input type="text" name="userid" />

      <label>Password *</label>
      <input type="password" name="pass" />

      <label>Email *</label>
      <input type="email" name="email" />

      <label>Mobile Number *</label>
      <input type="text" name="mobile" maxlength="10" />

      <label>Address *</label>
      <textarea name="address" rows="3"></textarea>

      <label>Date of Birth *</label>
      <input type="date" name="dob" />

      <label>Gender *</label>
      <select name="gender">
        <option>--Select--</option>
        <option>MALE</option>
        <option>FEMALE</option>
      </select>

      <label>Profile Picture *</label>
      <input type="file" name="pic" />

      <div class="form-actions">
        <input type="submit" value="Register" />
      </div>

      <div class="back-link">
        <a href="U_Login.jsp">Back to Login</a>
      </div>
    </form>
  </div>

  <div class="sidebar">
    <a href="index.html">Home</a> |
    <a href="U_Login.jsp">User</a> |
    <a href="A_Login.jsp">Admin</a>
  </div>

  <div class="footer">
    &copy; 2025 Secure Forensic Systems. All rights reserved.
  </div>
</body>
</html>
