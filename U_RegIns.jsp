<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" 
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>User Register Status...</title>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

  <!-- Cleaned styling -->
  <style type="text/css">
    body {
      font-family: 'Segoe UI', sans-serif;
      margin: 0;
      padding: 0;
      background-color: #f4f6f8;
      color: #333;
    }

    .main {
      padding-bottom: 40px;
    }

    .header_resize {
      padding: 20px;
      background-color: #2c3e50;
      text-align: center;
      color: white;
    }

    .header_resize .logo h1 a {
      color: white;
      text-decoration: none;
      font-size: 20px;
      line-height: 1.5;
    }

    .menu_nav {
      background-color: #34495e;
      text-align: center;
      padding: 12px 0;
    }

    .menu_nav ul {
      list-style: none;
      padding: 0;
      margin: 0;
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

    .menu_nav ul li.active a {
      color: #f39c12;
    }

    .content_resize {
      display: flex;
      flex-wrap: wrap;
      max-width: 1000px;
      margin: 40px auto;
      gap: 30px;
    }

    .mainbar {
      flex: 2;
    }

    .sidebar {
      flex: 1;
      background-color: #fff;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.05);
    }

    .article {
      background: white;
      padding: 30px;
      border-radius: 8px;
      box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }

    h2 {
      color: #2980b9;
      font-size: 22px;
    }

    .post_content p {
      font-size: 16px;
      line-height: 1.6;
      margin: 10px 0;
      text-align: center;
    }

    .post_content p strong {
      color: #e74c3c;
      font-size: 18px;
    }

    .post_content a {
      text-decoration: none;
      color: #2980b9;
      font-weight: bold;
      margin: 0 10px;
    }

    .post_content a:hover {
      text-decoration: underline;
    }

    .sb_menu {
      list-style: none;
      padding-left: 0;
    }

    .sb_menu li {
      padding: 10px 0;
    }

    .sb_menu li a {
      text-decoration: none;
      color: #2c3e50;
      font-weight: bold;
    }

    .sb_menu li a:hover {
      color: #3498db;
    }

    .clr {
      clear: both;
    }

    .footer {
      text-align: center;
      font-size: 14px;
      padding: 20px;
      color: #999;
      margin-top: 40px;
    }

    .style5 {
      font-size: 24px;
    }

    .style6 {
      color: #e74c3c;
    }
  </style>
</head>

<body>
<div class="main">
  <div class="header">
    <div class="header_resize">
      <div class="searchform"></div>
      <div class="logo">
        <h1>
          <a href="index.html">
            <span class="style5">
              Improving Digital Forensic Security A Secure Storage Model With Authentication and Optimal Key Generation Based Encryption
            </span>
          </a>
        </h1>
      </div>
    </div>
  </div>

  

  <div class="content">
    <div class="content_resize">
      <div class="mainbar">
        <div class="article">
          <h2 class="style5">&nbsp;</h2>
          <div class="post_content">
            <h2 class="style6">User Registration Status</h2>

            <%@ include file="connect.jsp" %>
            <%@ page import="java.io.*" %>
            <%@ page import="java.util.*" %>
            <%@ page import="com.oreilly.servlet.*" %>
            <%
              ArrayList list = new ArrayList();
              ServletContext context = getServletContext();
              String dirName = context.getRealPath("Gallery/");
              String paramname=null,uname="",pass="",email="",mno="",addr="",dob="",gender="",pincode="",location="",image=null,cloud=null,bin = "";
              FileInputStream fs=null;
              File file1 = null;

              try {
                MultipartRequest multi = new MultipartRequest(request, dirName, 10 * 1024 * 1024);
                Enumeration params = multi.getParameterNames();

                while (params.hasMoreElements()) {
                  paramname = (String) params.nextElement();
                  if(paramname.equalsIgnoreCase("userid")) uname=multi.getParameter(paramname);
                  if(paramname.equalsIgnoreCase("pass")) pass=multi.getParameter(paramname);
                  if(paramname.equalsIgnoreCase("email")) email=multi.getParameter(paramname);
                  if(paramname.equalsIgnoreCase("mobile")) mno=multi.getParameter(paramname);
                  if(paramname.equalsIgnoreCase("address")) addr=multi.getParameter(paramname);
                  if(paramname.equalsIgnoreCase("dob")) dob=multi.getParameter(paramname);
                  if(paramname.equalsIgnoreCase("gender")) gender=multi.getParameter(paramname);
                  if(paramname.equalsIgnoreCase("location")) location=multi.getParameter(paramname);
                }

                int f = 0;
                Enumeration files = multi.getFileNames();
                while (files.hasMoreElements()) {
                  paramname = (String) files.nextElement();
                  if(paramname != null) {
                    f = 1;
                    image = multi.getFilesystemName(paramname);
                    String fPath = context.getRealPath("Gallery\\"+image);
                    file1 = new File(fPath);
                    fs = new FileInputStream(file1);
                    list.add(fs);

                    FileInputStream fis = new FileInputStream(fPath);
                    StringBuffer sb1 = new StringBuffer();
                    int i = 0;
                    while ((i = fis.read()) != -1) {
                      String hex = Integer.toHexString(i);
                      sb1.append(hex);
                      for(int i1= 0; i1 < hex.length(); i1++) {
                        int iHex = Integer.parseInt(""+hex.charAt(i1),16);
                        String binFragment = Integer.toBinaryString(iHex);
                        while(binFragment.length() < 4) binFragment = "0" + binFragment;
                        bin += binFragment;
                      }
                    }
                  }
                }

                FileInputStream fs1 = null;

                if(uname.equals("")||pass.equals("")||email.equals("")||mno.equals("")||addr.equals("")||gender.equals("--Select--")|dob.equals("")) {
            %>
            <br/>
            <p><strong>Please enter all the details..</strong></p>
            <p><a href="U_Register.jsp">Back</a></p>
            <%
              } else {
                String query1="select * from user where username='"+uname+"' "; 
                Statement st1=connection.createStatement();
                ResultSet rs1=st1.executeQuery(query1);

                if (rs1.next()) {
            %>
            <br/>
            <p><strong>User Name Already Exist..</strong></p>
            <p><a href="U_Register.jsp">Back</a></p>
            <%
                } else {
                  String status = "Waiting";
                  PreparedStatement ps = connection.prepareStatement("insert into user(username,password,email,mobile,address,dob,gender,status,image) values(?,?,?,?,?,?,?,?,?)");
                  ps.setString(1,uname);
                  ps.setString(2,pass);
                  ps.setString(3,email);	
                  ps.setString(4,mno);
                  ps.setString(5,addr);
                  ps.setString(6,dob);
                  ps.setString(7,gender);
                  ps.setString(8,status);
                  ps.setBinaryStream(9, (InputStream)fs, (int)(file1.length()));	

                  if(f == 0)
                    ps.setObject(8,null);
                  else if(f == 12) {
                    fs1 = (FileInputStream)list.get(0);
                    ps.setBinaryStream(8,fs1,fs1.available());
                  }

                  int x=ps.executeUpdate();
                  if(x>0) {
            %>
            <br/>
            <p><strong>Registration Successful..</strong></p>
            <p>
              <a href="U_Register.jsp">Back..</a>
              <a href="U_Login.jsp" style="margin-left:15px;">Login..</a>
            </p>
            <%
                    }
                  }
                }
              } catch (Exception e) {
                out.println(e);
              }
            %>
          </div>
        </div>
      </div>

      <div class="sidebar">
        <div class="gadget">
          <h2><span>Sidebar</span> Menu</h2>
          <ul class="sb_menu">
            <li><a href="index.html">Home</a></li>
            <li><a href="U_Login.jsp">User</a></li>
          </ul>
        </div>
      </div>

      <div class="clr"></div>
    </div>
  </div>

  <div class="footer">
    &copy; 2025 Secure Forensic Storage System. All rights reserved.
  </div>
</div>
<div align="center"></div>
</body>
</html>
