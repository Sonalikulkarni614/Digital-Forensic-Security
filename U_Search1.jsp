<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ include file="connect.jsp" %>
<%@ page import="java.util.*"%>
<%@ page import="java.text.*"%>
<%@ page import="java.util.Date"%>
<%@ page import="java.sql.*"%>
<%@ page import="com.oreilly.servlet.*,java.lang.*,java.text.SimpleDateFormat,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec"%>
<%@ page import="org.bouncycastle.util.encoders.Base64"%>
<%@ page import="java.util.Random,java.io.PrintStream, java.io.FileOutputStream, java.io.FileInputStream, java.security.DigestInputStream, java.math.BigInteger, java.security.MessageDigest, java.io.BufferedInputStream" %>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>Decrypted Data Details</title>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
  <style type="text/css">
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', sans-serif;
      background-color: #f4f6f8;
      color: #333;
    }

    .style15 {
      font-size: 26px;
      color: #2c3e50;
      font-weight: bold;
      text-align: center;
      margin: 30px 0 10px;
    }

    .style17 {
      font-size: 24px;
    }

    .style19 {
      color: #e74c3c;
    }

    .main {
      padding-bottom: 40px;
    }

    .header_resize {
      padding: 20px 0;
      background-color: #2c3e50;
      color: white;
      text-align: center;
    }

    .logo h1 a {
      color: white;
      text-decoration: none;
      font-size: 20px;
      line-height: 1.4;
    }

    .menu_nav {
      background-color: #34495e;
      padding: 12px;
      text-align: center;
    }

    .menu_nav ul {
      list-style: none;
      margin: 0;
      padding: 0;
    }

    .menu_nav ul li {
      display: inline;
      margin: 0 15px;
    }

    .menu_nav ul li a {
      color: white;
      text-decoration: none;
      font-weight: bold;
    }

    .menu_nav ul li a:hover {
      text-decoration: underline;
    }

    table {
      width: 90%;
      max-width: 1000px;
      margin: 30px auto;
      background-color: white;
      border-collapse: collapse;
      border-radius: 8px;
      box-shadow: 0 0 10px rgba(0,0,0,0.1);
      overflow: hidden;
    }

    th {
      background-color: #34495e;
      color: white;
      font-size: 16px;
      padding: 14px;
      border-bottom: 1px solid #ddd;
    }

    td {
      font-size: 15px;
      padding: 12px;
      text-align: center;
      border-bottom: 1px solid #eaeaea;
      color: #2c3e50;
    }

    textarea {
      width: 90%;
      height: 120px;
      font-size: 14px;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 6px;
      resize: none;
      background-color: #fefefe;
      color: #333;
    }

    .back-link {
      text-align: center;
      margin-top: 20px;
      font-size: 16px;
    }

    .back-link a {
      color: #2980b9;
      text-decoration: none;
      font-weight: bold;
    }

    .back-link a:hover {
      text-decoration: underline;
    }

    .footer {
      text-align: center;
      margin-top: 40px;
      padding: 20px;
      font-size: 13px;
      color: #888;
    }
  </style>
</head>

<body>
<div class="main">
  <div class="header">
    <div class="header_resize">
      <div class="logo">
        <h1 style="font-size: 24px;"><a href="index.html" class="style17">Improving Digital Forensic Security A Secure Storage Model With Authentication and Optimal Key Generation Based Encryption</a></h1>
      </div>
    </div>
  </div>

  <div class="menu_nav">
    <ul>
      <li class="active"><a href="index.html"><span>Home Page</span></a></li>
    </ul>
  </div>

  <div class="content">
    <p class="style15">View Dataset Details</p>
    <div class="back-link"><a href="U_Main.jsp">← Back</a></div>

    <table border="1" cellpadding="0" cellspacing="0">
      <tr>
        <th>PID</th>	
        <th>Date & Time</th>
        <th>Decrypted Post</th>
        <th>Hash Code</th>
      </tr>

      <%
      String Pid=request.getParameter("Pid");
      String s1,s2,s3,s4;
      int i=0;
      try {	
        String str="select * from datasets where Pid='"+Pid+"' "; 
        Statement st=connection.createStatement();
        ResultSet rs=st.executeQuery(str);
        if ( rs.next() ) {
          i=rs.getInt(1);
          s1=rs.getString(2);
          s2=rs.getString(3);
          s3=rs.getString(4);
          s4=rs.getString(5);

          String keys = "ef50a0ef2c3e3a5f";
          byte[] keyValue = keys.getBytes();
          Key key = new SecretKeySpec(keyValue, "AES");
          Cipher c = Cipher.getInstance("AES");
          c.init(Cipher.DECRYPT_MODE, key);
          String decryptedValue = new String(Base64.decode(s3.getBytes()));
      %>
      <tr>
        <td><%=s1%></td>
        <td><%=s2%></td>
        <td><textarea readonly><%=decryptedValue%></textarea></td>
        <td><%=s4%></td>
      </tr>
      <%
          }
        } catch(Exception e) {
          out.println(e.getMessage());
        }
      %>
    </table>
  </div>

  <div class="footer">
    &copy; 2025 Secure Forensic Storage System. All rights reserved.
  </div>
</div>
</body>
</html>
