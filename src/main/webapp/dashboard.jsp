<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session == null || session.getAttribute("studentId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Dashboard</title>
    <link rel="stylesheet" href="assets/style.css">
</head>
<body>
<header class="topbar">
    <a class="wordmark" href="student">College Portal</a>
    <nav><a href="fees">Fee details</a><a href="logout">Logout</a></nav>
</header>
<main class="content">
    <div class="page-heading">
        <div><p class="eyebrow">STUDENT ACCOUNT</p><h1>Student dashboard</h1>
        <p class="muted">Your academic profile and information.</p></div>
        <span class="status-pill">Active session</span>
    </div>
    <section class="panel">
        <h2>Personal & academic details</h2>
        <div class="details-grid">
            <div class="detail"><span>Full name</span><strong>${name}</strong></div>
            <div class="detail"><span>Date of birth</span><strong>${dob}</strong></div>
            <div class="detail"><span>Academic year</span><strong>${year}</strong></div>
            <div class="detail"><span>Course</span><strong>${course}</strong></div>
            <div class="detail"><span>Marks</span><strong>${marks}</strong></div>
        </div>
        <a class="button" href="fees">View fee details</a>
    </section>
</main>
</body>
</html>
