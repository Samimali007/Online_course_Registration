<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Course Details - ${course.title}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600&display=swap" rel="stylesheet">
    
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap');
        
        :root {
            --bg-color: #f4f6fa;
            --text-color: #1f2937;
            --sidebar-color: #ffffff;
            --primary-color: #FF6F61;
            --card-color: #ffffff;
        }

        body.dark {
            --bg-color: #111827;
            --text-color: #f9fafb;
            --sidebar-color: #1f2937;
            --card-color: #374151;
        }

        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-color);
            transition: 0.3s;
        }

        .sidebar {
            height: 100vh;
            width: 250px;
            background-color: var(--sidebar-color);
            position: fixed;
            padding: 30px 20px;
            border-right: 1px solid #e5e7eb;
            display: flex;
            flex-direction: column;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
        }

        .sidebar h2 {
            font-weight: 700;
            color: linear-gradient(135deg, var(--primary-color), var(--primary-hover));
        }

        .sidebar ul {
            list-style: none;
            padding-left: 0;
            margin-top: 40px;
        }

        .sidebar ul li {
            margin: 20px 0;
            font-size: 16px;
            cursor: pointer;
            transition: color 0.2s;
        }

        .sidebar ul li:hover {
            color: var(--primary-color);
        }

        .main {
            margin-left: 270px;
            padding: 30px;
        }

        .course-detail-card {
            background: var(--card-color);
            border-radius: 16px;
            padding: 20px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.04);
            max-width: 800px;
            margin: 0 auto;
        }

        .course-detail-card img {
            width: 100%;
            max-height: 400px;
            object-fit: cover;
            border-radius: 12px;
        }

        .badge {
            font-size: 14px;
            padding: 6px 12px;
            border-radius: 20px;
        }

        .enroll-btn {
            margin-top: 20px;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            background-color: var(--primary-color);
            color: white;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.2s;
        }

        .enroll-btn:hover {
            background-color: #A2414C;
        }

        .course-title {
            font-weight: 700;
            font-size: 28px;
            margin-top: 15px;
        }

        .course-description {
            font-size: 16px;
            color: #6b7280;
            margin-top: 10px;
            line-height: 1.6;
        }

        .course-info {
            font-size: 14px;
            color: #1f2937;
            margin-top: 10px;
        }

        .course-info span {
            font-weight: 600;
        }

        .alert {
            margin-bottom: 20px;
            padding: 10px;
            border-radius: 8px;
            font-family: 'Poppins', sans-serif;
        }

        .alert-success {
            background-color: #d4edda;
            color: #155724;
        }

        .alert-danger {
            background-color: #f8d7da;
            color: #721c24;
        }

        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 600;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="logo-container" style="text-align:center; margin-bottom: 20px;">
            <img src="assests/logo.png" alt="AIT Logo" style="width: 120px; height: auto;"/>
        </div>
        <h5 style="text-align:center; font-weight:700; margin-bottom: 30px; color: #A61B2A;">
            AIT Course Hub
        </h5>
        <ul>
            <li><a href="Welcome.jsp" style="text-decoration: none; color: inherit;">Dashboard</a></li>
            <li>My Courses</li>
            <li>Groups</li>
            <li>Messages</li>
            <li>Transactions</li>
            <li>Settings</li>
        </ul>
    </div>

    <div class="main">
        <a href="Welcome.jsp" class="back-link">← Back to Dashboard</a>

        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">
                ${successMessage}
                <% session.removeAttribute("successMessage"); %>
            </div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">
                ${errorMessage}
                <% session.removeAttribute("errorMessage"); %>
            </div>
        </c:if>

        <div class="course-detail-card">
            <img src="${course.image_url}" alt="${course.title}"/>
            <h2 class="course-title">${course.title}</h2>
            <span class="badge bg-${course.badge_color}">${course.category}</span>
            <p class="course-description">${course.description}</p>
            <p class="course-info"><span>Instructor:</span> ${course.instructor}</p>
            <p class="course-info"><span>Duration:</span> ${course.duration}</p>
            <form action="EnrollCourseServlet" method="post">
                <input type="hidden" name="course_id" value="${course.course_id}">
                <button type="submit" class="enroll-btn">Enroll Now</button>
            </form>
        </div>
    </div>
</body>
</html>