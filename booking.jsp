<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking Result</title>
</head>
<body>
<%
String name = request.getParameter("name");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String pack = request.getParameter("pack");
String date = request.getParameter("date");
String message = request.getParameter("message");
Connection con = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/elite_weddings", "root", "root");
    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO bookings (full_name, email, phone, package_selected, event_date, additional_notes) VALUES (?, ?, ?, ?, ?, ?)"
    );

    ps.setString(1, name);
    ps.setString(2, email);
    ps.setString(3, phone);
    ps.setString(4, pack);
    ps.setString(5, date);
    ps.setString(6, message);

    int m = ps.executeUpdate();
    if (m > 0) {
        out.println("<div style='padding: 20px; background-color: #e6f7ff; border-left: 6px solid #1890ff; font-family: Arial, sans-serif;'>");
        out.println("<h2 style='color: #1890ff;'>🎉 Thank You, " + name + "!</h2>");
        out.println("<p>We're absolutely thrilled to be part of your special day. Your booking for the <strong>" + pack + "</strong> package on <strong>" + date + "</strong> has been received.</p>");
        out.println("<p>Our team will reach out to you shortly to finalize the details and ensure everything is magical. ✨</p>");
        out.println("<p style='margin-top: 10px;'>Until then, feel free to reach out with any questions or ideas — we're here to help bring your dream wedding to life.</p>");
        out.println("<p style='font-style: italic; margin-top: 20px;'>– The Elite Weddings Team 💍</p>");
        out.println("</div>");
    } else {
        out.println("<div style='padding: 20px; background-color: #fff4e5; border-left: 6px solid #faad14; font-family: Arial, sans-serif;'>");
        out.println("<h2 style='color: #d46b08;'>Oops!</h2>");
        out.println("<p>We couldn't complete your booking at this time. Please try again or contact us directly.</p>");
        out.println("</div>");
    }

} catch(Exception e) {
    out.println("<div style='padding: 20px; background-color: #ffe6e6; border-left: 6px solid #ff4d4f; font-family: Arial, sans-serif;'>");
    out.println("<h2 style='color: #a8071a;'>Error saving booking</h2>");
    out.println("<p>" + e.getMessage() + "</p>");
    out.println("</div>");
}
%>
</body>
</html>
