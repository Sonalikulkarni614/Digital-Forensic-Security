<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>Upload Datasets</title>
  <meta charset="utf-8" />
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background-color: #f5f7fa;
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
      margin: 0;
      line-height: 1.4;
    }

    .nav {
      background-color: #34495e;
      padding: 10px;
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
      max-width: 800px;
      margin: 40px auto;
      padding: 30px;
      background-color: white;
      border-radius: 8px;
      box-shadow: 0 0 10px rgba(0,0,0,0.1);
      text-align: center;
    }

    h2 {
      color: #27ae60;
      margin-bottom: 20px;
    }

    .btn {
      padding: 10px 20px;
      background-color: #2980b9;
      color: white;
      text-decoration: none;
      border-radius: 5px;
      font-weight: bold;
      display: inline-block;
      margin-top: 20px;
    }

    .btn:hover {
      background-color: #1f6690;
    }

    .footer {
      text-align: center;
      padding: 20px;
      color: #888;
      font-size: 13px;
      margin-top: 30px;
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
    <h2>Datasets Uploaded Successfully ✅</h2>
    <p>Your file has been securely encrypted and stored with hash computation.</p>
    <a href="U_Upload_Datasets.jsp" class="btn">← Back</a>
  </div>

  <div class="footer">
    &copy; 2025 Secure Forensic Storage System. All rights reserved.
  </div>
</body>
</html>
