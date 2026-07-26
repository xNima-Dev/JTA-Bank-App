<%--
  Created by IntelliJ IDEA.
  User: mac
  Date: 2026-07-23
  Time: 09:40
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Login to JTA Bank</title>
</head>
<body>

<h1>Login</h1>

<%if (request.getAttribute("error") != null) { %>

<p style="color: red"><%= request.getAttribute("error")%>
</p>

<% } %>


<form action="login" method="post">

    <table>
        <tr>
            <th>Email</th>
            <td>
                <input type="email" id="email" name="email" required>
            </td>
        </tr>
        <tr>
            <th>Password</th>
            <td>
                <input type="password" id="password" name="password" required>
            </td>
        </tr>
        <tr>
            <th></th>
            <td>
                <input type="submit">Login</input>
            </td>
        </tr>
    </table>

<%--    <label for="email">Please Enter Your Email Address</label>--%>
<%--    <input type="email" id="email" name="email" required>--%>
<%--    <br>--%>

<%--    <label for="password">Please Enter Your Password</label>--%>
<%--    <input type="password" id="password" name="password" required>--%>
<%--    <br>--%>

<%--    <button type="submit">Login</button>--%>
</form>

<p>You haven't a account? <a href="register.jsp.jsp">Go to Register</a></p>

</body>
</html>
