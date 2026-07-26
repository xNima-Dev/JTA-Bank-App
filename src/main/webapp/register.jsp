<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Register | JTA Bank</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container auth-container">
    <div class="glass-card" style="max-width: 500px; width: 100%;">
        <h1 class="card-title">Create Account</h1>

        <%if (request.getAttribute("error") != null) { %>
            <div class="error-msg"><%= request.getAttribute("error")%></div>
        <% } %>

        <form action="register" method="post">
            <div class="form-group">
                <label for="name">Full Name</label>
                <input type="text" id="name" name="name" class="form-control" required placeholder="Enter your full name">
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" class="form-control" required placeholder="Enter your email">
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" class="form-control" required placeholder="Create a strong password">
            </div>

            <button type="submit" class="btn mt-4">Join JTA Bank</button>
        </form>

        <p class="text-center mt-4" style="color: var(--text-secondary);">
            Already have an account? <a href="login.jsp" class="custom-link">Go to login</a>
        </p>
    </div>
</div>

</body>
</html>
