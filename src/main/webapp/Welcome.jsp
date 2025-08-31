<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.sql.*, java.util.*, com.google.gson.Gson" %>
<%
// Database connection details
String DB_URL = "jdbc:mysql://localhost:3306/online_course?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
String DB_USER = "root";
String DB_PASSWORD = "root@123";

// Get user username from session
String username = (String) session.getAttribute("username");
String userName = "";
List<Map<String, Object>> enrolledCourses = new ArrayList<>();
List<Map<String, Object>> availableCourses = new ArrayList<>();

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

    // Get user name
    pstmt = conn.prepareStatement("SELECT name FROM users WHERE username = ?");
    pstmt.setString(1, username);
    rs = pstmt.executeQuery();
    if (rs.next()) {
        userName = rs.getString("name");
    }
    rs.close();
    pstmt.close();

    // Get enrolled courses and progress
    pstmt = conn.prepareStatement(
        "SELECT c.course_id, c.title, c.category, c.image_url, c.badge_color, c.description, c.instructor, p.progress_percentage " +
        "FROM course c LEFT JOIN user_progress p ON c.course_id = p.course_id AND p.user_id = ? WHERE p.progress_id IS NOT NULL"
    );
    pstmt.setString(1, username);
    rs = pstmt.executeQuery();
    while (rs.next()) {
        Map<String, Object> course = new HashMap<>();
        course.put("course_id", rs.getInt("course_id"));
        course.put("title", rs.getString("title"));
        course.put("category", rs.getString("category"));
        course.put("image_url", rs.getString("image_url"));
        course.put("badge_color", rs.getString("badge_color"));
        course.put("description", rs.getString("description"));
        course.put("instructor", rs.getString("instructor"));
        course.put("progress_percentage", rs.getInt("progress_percentage"));
        enrolledCourses.add(course);
    }
    rs.close();
    pstmt.close();

    // Get available courses (not enrolled by the user)
    pstmt = conn.prepareStatement(
        "SELECT course_id, title, category, image_url, badge_color, description, instructor, duration " +
        "FROM course WHERE course_id NOT IN (" +
        "SELECT course_id FROM user_progress WHERE user_id = ?)"
    );
    pstmt.setString(1, username);
    rs = pstmt.executeQuery();
    while (rs.next()) {
        Map<String, Object> course = new HashMap<>();
        course.put("course_id", rs.getInt("course_id"));
        course.put("title", rs.getString("title"));
        course.put("category", rs.getString("category"));
        course.put("image_url", rs.getString("image_url"));
        course.put("badge_color", rs.getString("badge_color"));
        course.put("description", rs.getString("description"));
        course.put("instructor", rs.getString("instructor"));
        course.put("duration", rs.getString("duration"));
        availableCourses.add(course);
    }
} catch (Exception e) {
    e.printStackTrace();
} finally {
    try {
        if (rs != null) rs.close();
        if (pstmt != null) pstmt.close();
        if (conn != null) conn.close();
    } catch (SQLException e) {
        e.printStackTrace();
    }
}

// Set attributes for JSTL
pageContext.setAttribute("userName", userName);
pageContext.setAttribute("enrolledCourses", enrolledCourses);
pageContext.setAttribute("availableCourses", availableCourses);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Course Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    
    <style>
        :root {
            --bg-color: #f4f6fa;
            --text-color: #1f2937;
            --sidebar-color: #ffffff;
            --primary-color: #FF6F61;
            --card-color: #ffffff;
            --progress-bg: #e5e7eb;
            --primary-hover: #ff5a4a;
            --text-secondary: #6b7280;
            --border-color: #e5e7eb;
            --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            --success-color: #059669;
            --success-hover: #047857;
            --danger-color: #dc2626;
            --warning-color: #d97706;
            --text-muted: #64748b;
            --radius-sm: 6px;
            --radius-md: 8px;
            --radius-lg: 12px;
            --radius-xl: 16px;
        }

        body.dark {
            --bg-color: #111827;
            --text-color: #f9fafb;
            --sidebar-color: #1f2937;
            --card-color: #374151;
            --progress-bg: #4b5563;
            --text-secondary: #d1d5db;
            --border-color: #374151;
            --text-muted: #9ca3af;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-color);
            line-height: 1.6;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            font-size: 14px;
        }

        .sidebar {
            height: 100vh;
            width: 280px;
            background: var(--sidebar-color);
            position: fixed;
            padding: 32px 24px;
            border-right: 1px solid var(--border-color);
            display: flex;
            flex-direction: column;
            box-shadow: var(--shadow);
            z-index: 1000;
        }

        .logo-container {
            text-align: center;
            margin-bottom: 32px;
            padding-bottom: 24px;
            border-bottom: 1px solid var(--border-color);
        }

        .logo-container img {
            width: 140px;
            height: auto;
            filter: drop-shadow(0 2px 4px rgb(0 0 0 / 0.1));
        }

        .sidebar h5 {
            text-align: center;
            font-weight: 700;
            font-size: 18px;
            margin-bottom: 40px;
            background: linear-gradient(135deg, #A61B2A, #dc2626);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .sidebar ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .sidebar ul li {
            margin: 8px 0;
            padding: 12px 16px;
            font-size: 15px;
            font-weight: 500;
            cursor: pointer;
            border-radius: var(--radius-md);
            transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
            color: var(--text-secondary);
            position: relative;
        }

        .sidebar ul li:hover {
            background-color: var(--progress-bg);
            color: var(--primary-color);
            transform: translateX(4px);
        }

        .sidebar ul li::before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            transform: translateY(-50%);
            width: 3px;
            height: 0;
            background: var(--primary-color);
            border-radius: 0 2px 2px 0;
            transition: height 0.2s ease;
        }

        .sidebar ul li:hover::before {
            height: 24px;
        }

        .main {
            margin-left: 280px;
            padding: 32px 40px;
            min-height: 100vh;
            max-width: calc(100vw - 280px);
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
            padding: 24px 0;
        }

        .welcome-text h4 {
            font-weight: 700;
            font-size: 28px;
            margin-bottom: 8px;
            color: var(--text-color);
            letter-spacing: -0.025em;
        }

        .welcome-text p {
            color: var(--text-muted);
            font-size: 16px;
            font-weight: 400;
        }

        .profile {
            display: flex;
            align-items: center;
            gap: 24px;
        }

        .form-control {
            width: 320px;
            padding: 12px 16px 12px 44px;
            border: 1px solid var(--border-color);
            border-radius: var(--radius-lg);
            background: var(--sidebar-color);
            color: var(--text-color);
            font-size: 14px;
            font-weight: 400;
            transition: all 0.2s ease;
            box-shadow: var(--shadow);
            position: relative;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgb(37 99 235 / 0.1);
        }

        .search-container {
            position: relative;
        }

        .search-container::before {
            content: '\f002';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
            font-size: 14px;
            z-index: 10;
        }

        .notifications {
            width: 44px;
            height: 44px;
            background: var(--sidebar-color);
            border: 1px solid var(--border-color);
            border-radius: var(--radius-lg);
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: var(--shadow);
            position: relative;
        }

        .notifications:hover {
            background: var(--progress-bg);
            transform: translateY(-1px);
            box-shadow: var(--shadow-lg);
        }

        .notifications::after {
            content: '';
            position: absolute;
            top: 8px;
            right: 8px;
            width: 8px;
            height: 8px;
            background: var(--danger-color);
            border-radius: 50%;
            border: 2px solid var(--sidebar-color);
        }

        .dark-toggle {
            width: 44px;
            height: 44px;
            border: 1px solid var(--border-color);
            border-radius: var(--radius-lg);
            background: var(--sidebar-color);
            color: var(--text-color);
            font-size: 16px;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: var(--shadow);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .dark-toggle:hover {
            background: var(--progress-bg);
            transform: translateY(-1px);
            box-shadow: var(--shadow-lg);
        }

        h5 {
            font-weight: 700;
            font-size: 24px;
            color: var(--text-color);
            margin-bottom: 24px;
            letter-spacing: -0.025em;
        }

        .courses, .available-courses {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 24px;
            margin-top: 24px;
        }

        .course-card {
            background: var(--card-color);
            border-radius: var(--radius-xl);
            padding: 24px;
            border: 1px solid var(--border-color);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
        }

        .course-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-color), var(--success-color));
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .course-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-lg);
            border-color: var(--primary-color);
        }

        .course-card:hover::before {
            opacity: 1;
        }

        .course-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: var(--radius-lg);
            margin-bottom: 20px;
            transition: transform 0.3s ease;
        }

        .course-card:hover img {
            transform: scale(1.02);
        }

        .course-card h6 {
            font-weight: 600;
            font-size: 18px;
            margin: 16px 0 12px 0;
            color: var(--text-color);
            line-height: 1.4;
            letter-spacing: -0.025em;
        }

        .badge {
            font-size: 12px;
            font-weight: 600;
            padding: 6px 12px;
            border-radius: var(--radius-md);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .bg-primary { background-color: var(--primary-color) !important; color: white; }
        .bg-success { background-color: var(--success-color) !important; color: white; }
        .bg-warning { background-color: var(--warning-color) !important; color: white; }
        .bg-danger { background-color: var(--danger-color) !important; color: white; }
        .bg-secondary { background-color: var(--secondary-color) !important; color: white; }

        .course-description {
            font-size: 14px;
            color: var(--text-muted);
            margin: 12px 0;
            line-height: 1.6;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .course-instructor {
            font-size: 13px;
            color: var(--text-secondary);
            margin: 8px 0 16px 0;
            font-weight: 500;
        }

        .course-instructor::before {
            content: '\f007';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            margin-right: 6px;
            color: var(--text-muted);
        }

        .progress {
            height: 8px;
            border-radius: var(--radius-sm);
            background-color: var(--progress-bg);
            overflow: hidden;
            margin: 16px 0 8px 0;
            position: relative;
        }

        .progress-bar {
            height: 100%;
            background: linear-gradient(90deg, var(--primary-color), var(--success-color));
            border-radius: var(--radius-sm);
            transition: width 0.8s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
        }

        .progress-bar::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            animation: shimmer 2s infinite;
        }

        @keyframes shimmer {
            0% { transform: translateX(-100%); }
            100% { transform: translateX(100%); }
        }

        .button-group {
            display: flex;
            gap: 12px;
            margin-top: 20px;
            align-items: center;
        }

        .btn-base {
            padding: 12px 24px;
            border: none;
            border-radius: var(--radius-md);
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            position: relative;
            overflow: hidden;
        }

        .btn-base::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .btn-base:hover::before {
            left: 100%;
        }

        .enroll-btn {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-hover));
            color: white;
            box-shadow: var(--shadow);
        }

        .enroll-btn:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-lg);
        }

        .view-btn {
            background: var(--progress-bg);
            color: var(--text-secondary);
            border: 1px solid var(--border-color);
        }

        .view-btn:hover {
            background: var(--text-secondary);
            color: white;
            transform: translateY(-2px);
        }

        .continue-btn {
            background: linear-gradient(135deg, var(--success-color), var(--success-hover));
            color: white;
            box-shadow: var(--shadow);
        }

        .continue-btn:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-lg);
        }

        .alert {
            margin-bottom: 24px;
            padding: 16px 20px;
            border-radius: var(--radius-lg);
            font-weight: 500;
            border: none;
            position: relative;
            overflow: hidden;
        }

        .alert::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            bottom: 0;
            width: 4px;
        }

        .alert-success {
            background: linear-gradient(135deg, #dcfce7, #bbf7d0);
            color: #15803d;
            border-left: 4px solid var(--success-color);
        }

        .alert-success::before {
            background: var(--success-color);
        }

        .alert-danger {
            background: linear-gradient(135deg, #fef2f2, #fecaca);
            color: #b91c1c;
            border-left: 4px solid var(--danger-color);
        }

        .alert-danger::before {
            background: var(--danger-color);
        }

        small {
            color: var(--text-muted);
            font-size: 12px;
            font-weight: 500;
        }

        .mt-5 {
            margin-top: 48px !important;
        }

        .mt-2 {
            margin-top: 16px !important;
        }

        /* Form styling */
        form {
            display: inline;
        }

        /* Responsive design */
        @media (max-width: 1024px) {
            .courses, .available-courses {
                grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
                gap: 20px;
            }

            .main {
                padding: 24px 32px;
            }

            .form-control {
                width: 280px;
            }
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 260px;
            }

            .main {
                margin-left: 260px;
                padding: 20px 24px;
            }

            .header {
                flex-direction: column;
                gap: 20px;
                align-items: flex-start;
            }

            .profile {
                width: 100%;
                justify-content: space-between;
            }

            .form-control {
                width: 100%;
                max-width: 300px;
            }
        }

        /* Loading animation */
        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        .loading {
            animation: pulse 2s infinite;
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="logo-container">
           <img src="assests/logo.png" alt="AIT Logo"/>
        </div>
        <h5>AIT Course Hub</h5>
        <ul>
            <li><i class="fas fa-home"></i> Dashboard</li>
            <li><i class="fas fa-book"></i> My Courses</li>
            <li><i class="fas fa-users"></i> Groups</li>
            <li><i class="fas fa-comments"></i> Messages</li>
            <li><i class="fas fa-credit-card"></i> Transactions</li>
            <li><i class="fas fa-cog"></i> Settings</li>
        </ul>
    </div>

    <div class="main">
        <div class="header">
            <div class="welcome-text">
                <h4>Hello, ${userName} 👋</h4>
                <p>Welcome back, ready to continue learning?</p>
            </div>
            <div class="profile">
                <div class="search-container">
                    <input type="text" class="form-control" id="searchInput" placeholder="Search courses...">
                </div>
                <div class="notifications">
                    <i class="fas fa-bell"></i>
                </div>
                <button class="dark-toggle" onclick="toggleDarkMode()">
                    <i class="fas fa-moon"></i>
                </button>
            </div>
        </div>

        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i>
                ${successMessage}
                <% session.removeAttribute("successMessage"); %>
            </div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i>
                ${errorMessage}
                <% session.removeAttribute("errorMessage"); %>
            </div>
        </c:if>

        <h5 class="mt-5">Available Courses</h5>
        <div class="available-courses" id="availableCourseList">
            <c:forEach var="course" items="${availableCourses}">
                <div class="course-card">
                    <img src="${course.image_url}" alt="${course.title}"/>
                    <h6>${course.title}</h6>
                    <span class="badge bg-${course.badge_color}">${course.category}</span>
                    <p class="course-description">${course.description}</p>
                    <p class="course-instructor">Instructor: ${course.instructor}</p>
                    <div class="button-group">
                        <a href="ViewCourseServlet?course_id=${course.course_id}" class="btn-base view-btn">
                            <i class="fas fa-eye"></i> View
                        </a>
                        <form action="EnrollCourseServlet" method="post">
                            <input type="hidden" name="course_id" value="${course.course_id}">
                            <button type="submit" class="btn-base enroll-btn">
                                <i class="fas fa-plus"></i> Enroll Now
                            </button>
                        </form>
                    </div>
                </div>
            </c:forEach>
        </div>

        <h5 class="mt-5">Your Courses</h5>
        <div class="courses" id="courseList">
            <c:forEach var="course" items="${enrolledCourses}">
                <div class="course-card">
                    <img src="${course.image_url}" alt="${course.title}"/>
                    <h6>${course.title}</h6>
                    <span class="badge bg-${course.badge_color}">${course.category}</span>
                    <p class="course-description">${course.description}</p>
                    <p class="course-instructor">Instructor: ${course.instructor}</p>
                    <div class="mt-2">
                        <div class="progress">
                            <div class="progress-bar" style="width: ${course.progress_percentage}%;"></div>
                        </div>
                        <small><i class="fas fa-chart-line"></i> ${course.progress_percentage}% completed</small>
                    </div>
                    <div class="button-group">
                        <a href="CourseContentServlet?course_id=${course.course_id}" class="btn-base continue-btn">
                            <i class="fas fa-play"></i> Continue
                        </a>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <script>
        function toggleDarkMode() {
            document.body.classList.toggle('dark');
            const isDark = document.body.classList.contains('dark');
            const icon = document.querySelector('.dark-toggle i');
            icon.className = isDark ? 'fas fa-sun' : 'fas fa-moon';
            
            // Store preference
            localStorage.setItem('darkMode', isDark);
        }

        // Load dark mode preference
        if (localStorage.getItem('darkMode') === 'true') {
            document.body.classList.add('dark');
            document.querySelector('.dark-toggle i').className = 'fas fa-sun';
        }

        document.getElementById("searchInput").addEventListener("input", function () {
            let filter = this.value.toLowerCase();
            let cards = document.querySelectorAll(".course-card");
            
            cards.forEach(card => {
                let text = card.innerText.toLowerCase();
                if (text.includes(filter)) {
                    card.style.display = "block";
                    card.style.opacity = "1";
                    card.style.transform = "translateY(0)";
                } else {
                    card.style.opacity = "0";
                    card.style.transform = "translateY(20px)";
                    setTimeout(() => {
                        if (!card.innerText.toLowerCase().includes(document.getElementById("searchInput").value.toLowerCase())) {
                            card.style.display = "none";
                        }
                    }, 300);
                }
            });
        });

        // Add loading animation for images
        document.querySelectorAll('img').forEach(img => {
            img.addEventListener('load', function() {
                this.classList.remove('loading');
            });
            
            if (!img.complete) {
                img.classList.add('loading');
            }
        });

        // Smooth scroll for sidebar navigation
        document.querySelectorAll('.sidebar ul li').forEach(item => {
            item.addEventListener('click', function() {
                this.style.transform = 'scale(0.95)';
                setTimeout(() => {
                    this.style.transform = '';
                }, 150);
            });
        });
    </script>
</body>
</html>