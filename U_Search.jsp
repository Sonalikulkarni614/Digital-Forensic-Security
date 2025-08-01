<!DOCTYPE html>
<%@ include file="connect.jsp" %>
<%@ page import="java.util.*"%>
<%@ page import="java.text.*"%>
<%@ page import="java.sql.*"%>
<%@ page import="com.oreilly.servlet.*" %>
<%@ page import ="java.security.Key,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec"%>
<%@ page import="org.bouncycastle.util.encoders.Base64"%>
<%@ page import="java.io.*,java.util.Date" %>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>Search Topic Page</title>
  <meta charset="utf-8" />
  <style>
    * {
      box-sizing: border-box;
      font-family: 'Segoe UI', sans-serif;
    }

    body {
      margin: 0;
      padding: 0;
      background-color: #f0f2f5;
      color: #2c3e50;
    }

    .header {
      background-color: #2c3e50;
      color: white;
      padding: 25px;
      text-align: center;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
    }

    .header h1 {
      margin: 0;
      font-size: 20px;
      line-height: 1.6;
    }

    .menu_nav {
      background-color: #34495e;
      padding: 12px 0;
      text-align: center;
    }

    .menu_nav a {
      color: white;
      text-decoration: none;
      margin: 0 20px;
      font-weight: bold;
      font-size: 15px;
      transition: color 0.3s;
    }

    .menu_nav a:hover {
      color: #1abc9c;
    }

    .container {
      max-width: 800px;
      margin: 40px auto;
      background-color: #fff;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    }

    h2 {
      text-align: center;
      color: #2980b9;
      margin-bottom: 25px;
    }

    form {
      display: flex;
      flex-direction: column;
      align-items: center;
    }

    form label {
      font-weight: bold;
      margin-bottom: 10px;
      font-size: 16px;
    }

    input[type="text"] {
      width: 250px;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 6px;
      font-size: 14px;
      margin-bottom: 15px;
    }

    input[type="submit"] {
      background-color: #27ae60;
      color: white;
      border: none;
      padding: 10px 25px;
      border-radius: 6px;
      cursor: pointer;
      font-size: 15px;
      font-weight: bold;
    }

    input[type="submit"]:hover {
      background-color: #219150;
    }

    .info-note {
      margin-top: 10px;
      font-size: 13px;
      color: #555;
      text-align: center;
    }

    .result {
      margin-top: 30px;
      padding: 20px;
      background-color: #f9f9f9;
      border-left: 5px solid #27ae60;
      border-radius: 6px;
    }

    .result p {
      margin: 10px 0;
      font-size: 15px;
    }

    .result a {
      color: #3498db;
      text-decoration: none;
      font-weight: bold;
    }

    .result a:hover {
      text-decoration: underline;
    }

    .back-link {
      text-align: right;
      margin-top: 20px;
    }

    .back-link a {
      color: #2980b9;
      text-decoration: none;
      font-weight: bold;
      font-size: 14px;
    }

    .back-link a:hover {
      text-decoration: underline;
    }

    .footer {
      text-align: center;
      padding: 20px;
      font-size: 13px;
      color: #888;
      background-color: #f0f0f0;
      margin-top: 40px;
    }
  </style>
</head>
<body>
  <div class="header">
    <h1 style="font-size: 24px;">Improving Digital Forensic Security A Secure Storage Model With Authentication and Optimal Key Generation Based Encryption</h1>
  </div>

  <div class="menu_nav">
    <a href="index.html">Home Page</a>
  </div>

  <div class="container">
    <h2>Search Datasets</h2>
    <form name="s" action="U_Search.jsp" method="post">
      <label>Enter Keyword:</label>
      <input type="text" name="keyword" required />
      <input type="submit" name="submit" value="GO" />
      <p class="info-note">(Searching Datasets Based on Post Description)</p>
    </form>

    <div class="result">
      <% try {
        long Stime1 = System.currentTimeMillis();
        String keyword = request.getParameter("keyword").toLowerCase();
        int found = 0;
        Statement st8 = connection.createStatement();
        ResultSet rs8 = st8.executeQuery("select * from datasets");
        while(rs8.next()) {
          String s1 = rs8.getString(2);
          String s2 = rs8.getString(4);
          String keys = "ef50a0ef2c3e3a5f";
          Key key = new SecretKeySpec(keys.getBytes(), "AES");
          Cipher c = Cipher.getInstance("AES");
          c.init(Cipher.DECRYPT_MODE, key);
          String decryptedValue = new String(Base64.decode(s2.getBytes()));
          if (decryptedValue.toLowerCase().contains(keyword)) {
            found++;
      %>
        <p><strong>PID:</strong> <%=s1%></p>
        <p><a href="U_Search1.jsp?Pid=<%=s1%>">View Details</a></p>
        <hr />
      <% }}
        if(found==0) { out.print("<p>No Topics Found For Keyword <strong>" + keyword + "</strong></p>"); }
        SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
        SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
        Date now = new Date();
        String dt = sdfDate.format(now) + " " + sdfTime.format(now);
        String user = (String)application.getAttribute("uname");
        long endtime1 = System.currentTimeMillis();
        long tt = (endtime1 - Stime1);
        Statement st2 = connection.createStatement();
        st2.executeUpdate("insert into td(qname,uname,dt,td) values('" + keyword + "','" + user + "','" + dt + "','" + tt + "')");
      } catch(Exception e) {
        e.printStackTrace();
      } %>
    </div>

    <div class="back-link">
      <a href="U_Main.jsp">← Back</a>
    </div>
  </div>

  <div class="footer">
    &copy; 2025 Secure Forensic Storage System. All rights reserved.
  </div>
</body>
</html>
