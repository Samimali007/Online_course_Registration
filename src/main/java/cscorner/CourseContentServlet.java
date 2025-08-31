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
import javax.servlet.http.HttpSession;

@WebServlet("/CourseContentServlet")
public class CourseContentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String DB_URL = "jdbc:mysql://localhost:3306/online_course?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root@123";

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        String courseId = request.getParameter("course_id");
        Map<String, Object> course = new HashMap<>();

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Verify user is enrolled in the course
            pstmt = conn.prepareStatement(
                "SELECT c.course_id, c.title, c.description, c.instructor, c.image_url, c.badge_color, c.category, p.progress_percentage " +
                "FROM course c JOIN user_progress p ON c.course_id = p.course_id WHERE p.user_id = ? AND c.course_id = ?"
            );
            pstmt.setString(1, username);
            pstmt.setInt(2, Integer.parseInt(courseId));
            rs = pstmt.executeQuery();

            if (rs.next()) {
                course.put("course_id", rs.getInt("course_id"));
                course.put("title", rs.getString("title"));
                course.put("description", rs.getString("description"));
                course.put("instructor", rs.getString("instructor"));
                course.put("image_url", rs.getString("image_url"));
                course.put("badge_color", rs.getString("badge_color"));
                course.put("category", rs.getString("category"));
                course.put("progress_percentage", rs.getInt("progress_percentage"));
            } else {
                session.setAttribute("errorMessage", "You are not enrolled in this course or course not found");
                response.sendRedirect("Welcome.jsp");
                return;
            }

            request.setAttribute("course", course);
            request.getRequestDispatcher("CourseContent.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error loading course content: " + e.getMessage());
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

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        String courseId = request.getParameter("course_id");
        String action = request.getParameter("action");

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            if ("next".equals(action)) {
                // Get current progress
                pstmt = conn.prepareStatement("SELECT progress_percentage FROM user_progress WHERE user_id = ? AND course_id = ?");
                pstmt.setString(1, username);
                pstmt.setInt(2, Integer.parseInt(courseId));
                ResultSet rs = pstmt.executeQuery();
                int currentProgress = 0;
                if (rs.next()) {
                    currentProgress = rs.getInt("progress_percentage");
                }
                rs.close();
                pstmt.close();

                // Update progress (25% increments)
                int newProgress = currentProgress + 25;
                if (newProgress > 100) {
                    newProgress = 100;
                }

                pstmt = conn.prepareStatement("UPDATE user_progress SET progress_percentage = ? WHERE user_id = ? AND course_id = ?");
                pstmt.setInt(1, newProgress);
                pstmt.setString(2, username);
                pstmt.setInt(3, Integer.parseInt(courseId));
                pstmt.executeUpdate();

                session.setAttribute("successMessage", newProgress == 100 ? "Course completed!" : "Progress updated to " + newProgress + "%");
            } else if ("drop".equals(action)) {
                // Delete enrollment
                pstmt = conn.prepareStatement("DELETE FROM user_progress WHERE user_id = ? AND course_id = ?");
                pstmt.setString(1, username);
                pstmt.setInt(2, Integer.parseInt(courseId));
                pstmt.executeUpdate();

                session.setAttribute("successMessage", "Course dropped successfully");
                response.sendRedirect("Welcome.jsp");
                return;
            }

            // Redirect back to the course content page
            response.sendRedirect("CourseContentServlet?course_id=" + courseId);

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error processing request: " + e.getMessage());
            response.sendRedirect("CourseContentServlet?course_id=" + courseId);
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