<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
// Get parameters and trim them
String mob = request.getParameter("t1");
String pass = request.getParameter("t2");

// Validate inputs
if(mob == null || pass == null || mob.trim().isEmpty() || pass.trim().isEmpty()) {
    response.sendRedirect("login.jsp?error=empty");
    return;
}

// Trim the values
mob = mob.trim();
pass = pass.trim();

String url = "jdbc:mysql://localhost:3306/aimlb";
String user = "root";
String password = "admin";

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(url, user, password);

    // Use PreparedStatement to prevent SQL injection
    String sql = "SELECT * FROM student WHERE mobile=? AND password=?";
    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, mob);
    pstmt.setString(2, pass);
    rs = pstmt.executeQuery();

    if(rs.next()) {
        // Login successful - set session attributes
        session.setAttribute("smob", mob);
        session.setAttribute("spass", pass);

        // Redirect to dashboard
        response.sendRedirect("dashboard.jsp");
    } else {
        // Invalid credentials
        response.sendRedirect("login.jsp?error=invalid");
    }

} catch(ClassNotFoundException e) {
    out.println("<html><body style='background:#0a0e27; color:#ff0064; font-family:Arial; padding:50px; text-align:center;'>");
    out.println("<h2>Database Driver Error</h2>");
    out.println("<h3>MySQL JDBC Driver not found!</h3>");
    out.println("<p>" + e.getMessage() + "</p>");
    out.println("<p><a href='login.jsp' style='color:#00ff88;'>Go Back to Login</a></p>");
    out.println("</body></html>");
} catch(SQLException e) {
    out.println("<html><body style='background:#0a0e27; color:#ff0064; font-family:Arial; padding:50px; text-align:center;'>");
    out.println("<h2>Database Connection Error</h2>");
    out.println("<h3>Could not connect to database!</h3>");
    out.println("<p>Error: " + e.getMessage() + "</p>");
    out.println("<p><a href='login.jsp' style='color:#00ff88;'>Go Back to Login</a></p>");
    out.println("</body></html>");
} catch(Exception e) {
    out.println("<html><body style='background:#0a0e27; color:#ff0064; font-family:Arial; padding:50px; text-align:center;'>");
    out.println("<h2>Login Error</h2>");
    out.println("<h3>" + e.getMessage() + "</h3>");
    out.println("<p><a href='login.jsp' style='color:#00ff88;'>Go Back to Login</a></p>");
    out.println("</body></html>");
} finally {
    // Close resources properly
    try {
        if(rs != null) rs.close();
        if(pstmt != null) pstmt.close();
        if(conn != null) conn.close();
    } catch(SQLException e) {
        // Log the error
        e.printStackTrace();
    }
}
%>