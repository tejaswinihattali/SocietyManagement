<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Connection connection = null;
    PreparedStatement preparedStatement = null;
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/sms", "root", "root");

        if (request.getParameter("delete") != null) {
            String Id = request.getParameter("Id");
            String query = "DELETE FROM registration WHERE Id = ?";
            preparedStatement = connection.prepareStatement(query);
            preparedStatement.setString(1, Id);

            int rowsAffected = preparedStatement.executeUpdate();

            if (rowsAffected > 0) {
                out.println("<script>alert('Data Deleted Successfully..!!');");
                out.println("window.location.href = 'managemem.jsp';</script>");
            } else {
                out.println("<script>alert('Data not deleted, please try again..!!');");
                out.println("window.location.href = 'deleteUser.jsp';</script>");
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<script>alert('An error occurred. Please try again later.');");
        out.println("window.location.href = 'deleteUser.jsp';</script>");
    } finally {
        if (preparedStatement != null) preparedStatement.close();
        if (connection != null) connection.close();
    }
%>
