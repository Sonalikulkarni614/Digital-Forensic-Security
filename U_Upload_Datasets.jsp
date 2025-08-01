<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>Upload Datasets</title>
  <meta charset="utf-8" />
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background-color: #f4f6f8;
      margin: 0;
      padding: 0;
    }

    .header {
      background-color: #2c3e50;
      padding: 20px;
      color: white;
      text-align: center;
    }

    .header h1 {
      font-size: 18px;
      line-height: 1.4;
      margin: 0;
    }

    .nav {
      background-color: #34495e;
      padding: 10px 0;
      text-align: center;
    }

    .nav a {
      color: white;
      margin: 0 15px;
      text-decoration: none;
      font-weight: bold;
    }

    .nav a:hover {
      text-decoration: underline;
    }

    .container {
      max-width: 700px;
      margin: 40px auto;
      padding: 30px;
      background-color: white;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }

    h2 {
      color: #2980b9;
      text-align: center;
      margin-bottom: 30px;
    }

    form {
      text-align: center;
    }

    input[type="file"] {
      padding: 8px;
      width: 80%;
      border-radius: 4px;
      border: 1px solid #ccc;
      margin-bottom: 20px;
    }

    input[type="submit"] {
      padding: 10px 25px;
      background-color: #27ae60;
      color: white;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      font-weight: bold;
    }

    input[type="submit"]:hover {
      background-color: #219150;
    }

    .back-link {
      text-align: center;
      margin-top: 30px;
    }

    .back-link a {
      text-decoration: none;
      color: #2980b9;
      font-weight: bold;
    }

    .footer {
      text-align: center;
      padding: 20px;
      color: #888;
      font-size: 13px;
    }
  </style>
</head>

<body>

<div class="header">
  <h1 style="font-size: 24px;">Improving Digital Forensic Security A Secure Storage Model With Authentication and Optimal Key Generation Based Encryption</h1>
</div>

<div class="nav">
  <% String user = (String)application.getAttribute("user"); %>
  <a href="U_Main.jsp">Home</a>
 
  <a href="U_Login.jsp">Logout</a>
</div>

<div class="container">
  <h2>Upload Datasets</h2>
  <form name="vinform" action="U_Upload_Datasets1.jsp" method="post" enctype="multipart/form-data">
    <input type="file" name="fname" required /><br/>
    <input type="submit" name="Submit" value="Upload" />
  </form>

  <div class="back-link">
    <a href="U_Main.jsp">← Back to Dashboard</a>
  </div>
</div>

<div class="footer">
  &copy; 2025 Secure Forensic Storage System. All rights reserved.
</div>

</body>
</html>
