<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>College Portal | Student Login</title>
    <link rel="stylesheet" href="assets/style.css">
</head>
<body class="login-page">
<main class="login-card">
    <div class="brand-mark">CP</div>
    <p class="eyebrow">STUDENT SERVICES</p>
    <h1>Welcome back</h1>
    <p class="muted">Sign in to access your college account.</p>

    <% if ("1".equals(request.getParameter("error"))) { %>
        <div class="alert">Invalid username or password. Please try again.</div>
    <% } %>

    <form action="login" method="post">
        <label for="username">Username</label>
        <input id="username" name="username" type="text"
               placeholder="Enter your username" autocomplete="username" required>
        <label for="password">Password</label>
        <input id="password" name="password" type="password"
               placeholder="Enter your password" autocomplete="current-password" required>
        <button type="submit" class="button full">Sign in</button>
    </form>
    <p class="login-foot">College Student Portal</p>
</main>
</body>
</html>
