<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add notice</title>
    <link rel="stylesheet" href="dashstyle.css">
    <script src="https://kit.fontawesome.com/2edfbc5391.js"crossorigin="anonymous"></script>
    <style>
}
.contact-box{
	max-width: 850px;
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	justify-content: center;
	align-items: center;
	text-align: center;
	background-color: #fff;
	box-shadow: 0px 0px 19px 5px rgba(0,0,0,0.19);
}


.right{
	padding: 25px 40px;
}

h2{
	position: relative;
	padding: 0 180px 10px;
	margin-bottom: 10px;
  font-size: 35px;
}

.field{
	width: 50%;
	border: 2px solid rgba(0, 0, 0, 0);
	outline: none;
	background-color: white;
	padding: 0.5rem 1rem;
	font-size: 1.1rem;
	margin-bottom: 22px;
	transition: .3s;
}

.field:hover{
	background-color: #f5f5f7;
}

textarea{
	min-height: 150px;
}

.btn{
	width: 50%;
	padding: 0.5rem 1rem;
	background-color: #19B3D3;
	color: #fff;
	font-size: 1.1rem;
	border: none;
	outline: none;
	cursor: pointer;
	transition: .3s;
}

.btn:hover{
    background-color: #0B87A6;
}

.field:focus{
    border: 2px solid rgba(30,85,250,0.47);
    background-color: #fff;
}
    </style>
</head>
<body>
<input type="checkbox" id="check">
    <!--header area start-->
    <header>
      <label for="check">
        <i class="fas fa-bars" id="sidebar_btn"></i>
      </label>
      <div class="left_area">
        <h3>Society<span>NEXAS</span></h3>
      </div>
      <div class="right_area">
        <a href="logout.jsp" class="logout_btn">Logout</a>
      </div>
    </header>
    <!--header area end-->
    <!--sidebar start-->
    <div class="sidebar">
      <center>
        <img src="./Images/download.png" class="profile_image" alt="">
        <h4> Admin </h4>
      </center>
      <a href="managemem.jsp"><i class="fas fa-desktop"></i><span>Manage Members</span></a>
      <a href="addnotice.jsp"class="active"><i class="fas fa-bullhorn"></i><span>Add Notice</span></a>
      <a href="viewcomplaints.jsp"><i class="fas fa-envelope-open-text"></i><span>View Complaints</span></a>
      <a href="viewpayment.jsp" ><i class="fas fa-file-invoice-dollar"></i><span>View Payments</span></a>
      <a href="photo.jsp"><i class="fas fa-camera-retro"></i><span>Photo Gallery</span></a>
      <!-- <a href="#"><i class="fas fa-info-circle"></i><span>About</span></a>
      <a href="#"><i class="fas fa-sliders-h"></i><span>Settings</span></a> -->
    </div>
    <!--sidebar end--> 
    <div class="content"><br><br><br>
    <div class="container">
		<div class="contact-box">
			
			<div class="right">
				<h2>Create Notice</h2>
        <form action="#" method="POST">
          <input type="text" class="field" name="nname" placeholder="Notice Name" required>
          <input type="text" class="field" name="ntype" placeholder="Notice Type(Events,Rules,Meeting..etc)" required>
          <input type="date" class="field" name="ndate" placeholder="Notice Date" required>
          <textarea placeholder=" Enter Your Message" name="nmsg" class="field" required></textarea>
          <button class="btn" name="send_notice">Send</button>
        </form>
			</div>
		</div>
	</div>
</div>
</body>
</html>

<%@ page import="java.sql.*, java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Start session
    session = request.getSession();

    Connection connection = null;
    PreparedStatement preparedStatement = null;

    try {
        // Connect to database
        Class.forName("com.mysql.cj.jdbc.Driver");
        connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/sms", "root", "root");

        if (request.getParameter("send_notice") != null) {
            String nname = request.getParameter("nname");
            String ntype = request.getParameter("ntype");
            String ndate = request.getParameter("ndate");
            String nmsg = request.getParameter("nmsg");

            // Insert query
            String query = "INSERT INTO notices (nname, ntype, ndate, nmsg) VALUES (?, ?, ?, ?)";
            preparedStatement = connection.prepareStatement(query);
            preparedStatement.setString(1, nname);
            preparedStatement.setString(2, ntype);
            preparedStatement.setString(3, ndate);
            preparedStatement.setString(4, nmsg);

            int rowsAffected = preparedStatement.executeUpdate();

            if (rowsAffected > 0) {
                out.println("<script>alert('Notice Created...!!');");
                out.println("window.location.href = 'managemem.jsp';</script>");
            } else {
                out.println("<script>alert('Please try again');");
                out.println("window.location.href = 'addnotice.jsp';</script>");
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<script>alert('An error occurred. Please try again later.');");
        out.println("window.location.href = 'addnotice.jsp';</script>");
    } finally {
        if (preparedStatement != null) preparedStatement.close();
        if (connection != null) connection.close();
    }
%>
