package cscorner;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EnrollCourseServlet")
public class EnrollCourseServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    private static final String DB_URL = "jdbc:mysql://localhost:3306/online_course?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root@123";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        String courseId = request.getParameter("course_id");

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Verify user exists
            pstmt = conn.prepareStatement("SELECT username FROM users WHERE username = ?");
            pstmt.setString(1, username);
            var rs = pstmt.executeQuery();
            if (!rs.next()) {
                session.setAttribute("errorMessage", "User not found");
                response.sendRedirect("Welcome.jsp");
                return;
            }
            rs.close();
            pstmt.close();

            // Verify course exists
            pstmt = conn.prepareStatement("SELECT title FROM course WHERE course_id = ?");
            pstmt.setInt(1, Integer.parseInt(courseId));
            rs = pstmt.executeQuery();
            String courseTitle = "";
            if (!rs.next()) {
                session.setAttribute("errorMessage", "Invalid course ID");
                response.sendRedirect("Welcome.jsp");
                return;
            }
            courseTitle = rs.getString("title");
            rs.close();
            pstmt.close();

            // Check if already enrolled
            pstmt = conn.prepareStatement("SELECT progress_id FROM user_progress WHERE user_id = ? AND course_id = ?");
            pstmt.setString(1, username);
            pstmt.setInt(2, Integer.parseInt(courseId));
            rs = pstmt.executeQuery();
            if (rs.next()) {
                session.setAttribute("errorMessage", "You are already enrolled in " + courseTitle);
                response.sendRedirect("Welcome.jsp");
                return;
            }
            rs.close();
            pstmt.close();

            // Insert enrollment into user_progress
            pstmt = conn.prepareStatement(
                "INSERT INTO user_progress (user_id, course_id, progress_percentage, hours_spent, month) VALUES (?, ?, 0, 0, ?)"
            );
            pstmt.setString(1, username);
            pstmt.setInt(2, Integer.parseInt(courseId));
            pstmt.setString(3, "Jan"); // Default month, adjust as needed
            pstmt.executeUpdate();

            // Set success message
            session.setAttribute("successMessage", "Successfully enrolled in " + courseTitle);

            // Redirect back to dashboard
            response.sendRedirect("Welcome.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Enrollment failed: " + e.getMessage());
            response.sendRedirect("Welcome.jsp");
        } finally {
            try {
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}