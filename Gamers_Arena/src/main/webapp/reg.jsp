<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
// Get form parameters
String name = request.getParameter("t1");
String mobile = request.getParameter("t2");
String address = request.getParameter("t3");
String password = request.getParameter("t4");

// Validate inputs
if(name == null || mobile == null || address == null || password == null ||
   name.trim().isEmpty() || mobile.trim().isEmpty() || address.trim().isEmpty() || password.trim().isEmpty()) {
    response.sendRedirect("index.jsp?error=empty");
    return;
}

// Trim all values
name = name.trim();
mobile = mobile.trim();
address = address.trim();
password = password.trim();

// Validate mobile number format
if(!mobile.matches("\\d{10}")) {
    response.sendRedirect("index.jsp?error=invalid_mobile");
    return;
}

String url = "jdbc:mysql://localhost:3306/aimlb";
String user = "root";
String dbPassword = "admin";

Connection conn = null;
PreparedStatement checkStmt = null;
PreparedStatement insertStmt = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(url, user, dbPassword);

    // Check if mobile already exists
    String checkSql = "SELECT mobile FROM student WHERE mobile=?";
    checkStmt = conn.prepareStatement(checkSql);
    checkStmt.setString(1, mobile);
    rs = checkStmt.executeQuery();

    if(rs.next()) {
        // Mobile already exists
        response.sendRedirect("index.jsp?error=exists");
        return;
    }

    // Insert new student
    String insertSql = "INSERT INTO student (name, mobile, address, password) VALUES (?, ?, ?, ?)";
    insertStmt = conn.prepareStatement(insertSql);
    insertStmt.setString(1, name);
    insertStmt.setString(2, mobile);
    insertStmt.setString(3, address);
    insertStmt.setString(4, password);

    int result = insertStmt.executeUpdate();

    if(result > 0) {
        // Registration successful
        response.sendRedirect("login.jsp?success=registered");
    } else {
        // Registration failed
        response.sendRedirect("index.jsp?error=failed");
    }

} catch(ClassNotFoundException e) {
    out.println("<html><body style='background:#0a0e27; color:#ff0064; font-family:Arial; padding:50px; text-align:center;'>");
    out.println("<h2>Database Driver Error</h2>");
    out.println("<h3>MySQL JDBC Driver not found!</h3>");
    out.println("<p>" + e.getMessage() + "</p>");
    out.println("<p><a href='index.jsp' style='color:#00ff88;'>Go Back to Registration</a></p>");
    out.println("</body></html>");
} catch(SQLException e) {
    out.println("<html><body style='background:#0a0e27; color:#ff0064; font-family:Arial; padding:50px; text-align:center;'>");
    out.println("<h2>Database Error</h2>");
    out.println("<h3>Could not complete registration!</h3>");
    out.println("<p>Error: " + e.getMessage() + "</p>");
    out.println("<p><a href='index.jsp' style='color:#00ff88;'>Go Back to Registration</a></p>");
    out.println("</body></html>");
} catch(Exception e) {
    out.println("<html><body style='background:#0a0e27; color:#ff0064; font-family:Arial; padding:50px; text-align:center;'>");
    out.println("<h2>Registration Error</h2>");
    out.println("<h3>" + e.getMessage() + "</h3>");
    out.println("<p><a href='index.jsp' style='color:#00ff88;'>Go Back to Registration</a></p>");
    out.println("</body></html>");
} finally {
    // Close all resources
    try {
        if(rs != null) rs.close();
        if(checkStmt != null) checkStmt.close();
        if(insertStmt != null) insertStmt.close();
        if(conn != null) conn.close();
    } catch(SQLException e) {
        e.printStackTrace();
    }
}
%>