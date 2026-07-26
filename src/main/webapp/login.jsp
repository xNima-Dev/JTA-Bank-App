<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Login | JTA Bank</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container auth-container">
    <div class="glass-card" style="max-width: 450px; width: 100%;">
        <h1 class="card-title">Login to JTA Bank</h1>

        <%if (request.getAttribute("error") != null) { %>
            <div class="error-msg"><%= request.getAttribute("error")%></div>
        <% } %>
        
        <%if (request.getAttribute("message") != null) { %>
            <div class="success-msg"><%= request.getAttribute("message")%></div>
        <% } %>

        <form action="login" method="post">
            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" class="form-control" required placeholder="Enter your email">
            </div>
            
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" class="form-control" required placeholder="Enter your password">
            </div>

            <button type="submit" class="btn mt-4">Secure Login</button>
        </form>

        <p class="text-center mt-4" style="color: var(--text-secondary);">
            Don't have an account? <a href="register.jsp" class="custom-link">Register here</a>
        </p>
    </div>
</div>

</body>
</html>
