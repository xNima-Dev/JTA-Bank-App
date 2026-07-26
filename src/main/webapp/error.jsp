<%--
  Created by IntelliJ IDEA.
  User: mac
  Date: 2026-07-22
  Time: 11:08
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<html>
<head>
    <title>Error</title>
</head>
<body>

<h1>Something went wrong!</h1>
<br>
<div><%=exception != null ? exception.getMessage() : "An unexpected error occured."%></div>
<button onclick="window.location.href='index.jsp'">Go to Home</button>
</body>
</html>
