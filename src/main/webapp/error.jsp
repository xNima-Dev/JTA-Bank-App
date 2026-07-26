<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<html>
<head>
    <title>Error | JTA Bank</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container auth-container">
    <div class="glass-card" style="max-width: 500px; width: 100%; text-align: center;">
        <h1 class="card-title" style="background: var(--error-color); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">Oops! Something went wrong.</h1>

        <div class="error-msg mt-4" style="text-align: left; word-wrap: break-word;">
            <%= exception != null ? exception.getMessage() : "An unexpected error occurred." %>
        </div>

        <button onclick="window.location.href='index.jsp'" class="btn mt-4">Return to Home</button>
    </div>
</div>

</body>
</html>
