<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session == null || session.getAttribute("studentId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String status = (String) request.getAttribute("status");
    if (status == null) {
        response.sendRedirect("fees");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Fee Details</title>
    <link rel="stylesheet" href="assets/style.css">
</head>
<body>
<header class="topbar">
    <a class="wordmark" href="student">College Portal</a>
    <nav><a href="student">Dashboard</a><a href="logout">Logout</a></nav>
</header>
<main class="content narrow">
    <div class="page-heading">
        <div><p class="eyebrow">ACCOUNT SUMMARY</p><h1>Fee details</h1>
        <p class="muted">Your current academic fee summary.</p></div>
        <span class="fee-status <%= "Paid".equals(status) ? "paid" : "pending" %>"><%= status %></span>
    </div>
    <section class="panel">
        <div class="fee-row"><span>Total fee</span><strong>₹${total}</strong></div>
        <div class="fee-row"><span>Paid amount</span><strong>₹${paid}</strong></div>
        <div class="fee-row"><span>Pending amount</span><strong>₹${pending}</strong></div>
        <a class="button secondary" href="student">Back to dashboard</a>
    </section>
    <p class="muted small">This page displays fee status only. It does not accept or process payments.</p>
</main>
</body>
</html>
