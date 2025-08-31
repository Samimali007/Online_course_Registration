package cscorner;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ViewCourseServlet")
public class ViewCourseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String DB_URL = "jdbc:mysql://localhost:3306/online_course?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root@123";

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String courseId = request.getParameter("course_id");
        Map<String, Object> course = new HashMap<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Fetch course details
            pstmt = conn.prepareStatement(
                "SELECT course_id, title, category, image_url, badge_color, description, instructor, duration " +
                "FROM course WHERE course_id = ?"
            );
            pstmt.setInt(1, Integer.parseInt(courseId));
            rs = pstmt.executeQuery();

            if (rs.next()) {
                course.put("course_id", rs.getInt("course_id"));
                course.put("title", rs.getString("title"));
                course.put("category", rs.getString("category"));
                course.put("image_url", rs.getString("image_url"));
                course.put("badge_color", rs.getString("badge_color"));
                course.put("description", rs.getString("description"));
                course.put("instructor", rs.getString("instructor"));
                course.put("duration", rs.getString("duration"));
            } else {
                request.getSession().setAttribute("errorMessage", "Course not found");
                response.sendRedirect("Welcome.jsp");
                return;
            }

            // Set course details as request attribute
            request.setAttribute("course", course);

            // Forward to CourseDetail.jsp
            request.getRequestDispatcher("CourseDetail.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Error fetching course details: " + e.getMessage());
            response.sendRedirect("Welcome.jsp");
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}