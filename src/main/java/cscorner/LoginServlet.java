package cscorner;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DB_URL = "jdbc:mysql://localhost:3306/online_course?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root@123";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        HttpSession session = request.getSession();

        if (username != null) username = username.trim();
        if (password != null) password = password.trim();

        if (username == null || username.isEmpty() || password == null || password.isEmpty()) {
            session.setAttribute("errorMessage", "Username and password are required");
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // Hash the input password before comparison
            String hashedInputPassword = hashPassword(password);

            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                 PreparedStatement pstmt = conn.prepareStatement("SELECT password FROM users WHERE username = ?")) {

                pstmt.setString(1, username);
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        String storedPassword = rs.getString("password");

                        if (storedPassword != null && storedPassword.equals(hashedInputPassword)) {
                            session.setAttribute("username", username);
                            session.removeAttribute("errorMessage");
                            response.sendRedirect("Welcome.jsp");
                        } else {
                            session.setAttribute("errorMessage", "Invalid username or password");
                            response.sendRedirect("login.jsp");
                        }
                    } else {
                        session.setAttribute("errorMessage", "Invalid username or password");
                        response.sendRedirect("login.jsp");
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Login failed: " + e.getMessage());
            response.sendRedirect("login.jsp");
        }
    }

    // Password hashing method
    private String hashPassword(String password) throws NoSuchAlgorithmException {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        byte[] hashBytes = md.digest(password.getBytes(StandardCharsets.UTF_8));
        StringBuilder hexString = new StringBuilder();
        for (byte b : hashBytes) {
            hexString.append(String.format("%02x", b));
        }
        return hexString.toString();
    }
}
