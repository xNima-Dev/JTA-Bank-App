<%@ page import="lk.jiat.ee.bank.entity.Account" %>
<%@ page import="java.util.List" %><%--
  Created by IntelliJ IDEA.
  User: mac
  Date: 2026-07-23
  Time: 11:58
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>JTA Bank | Dashboard</title>
</head>
<body>

<nav>
    <a href="dashboard">Dashboard</a>
    <a href="diposit">Diposit</a>
    <a href="withdraw">Withdraw</a>
    <a href="transfer">Transfer</a>
    <a href="create-account">New Account</a>
    <a href="logout">Logout</a>
</nav>

<div>
    <h1>Deposit Money</h1>

    <%if (request.getAttribute("error") != null) { %>
        <p style="color: red"><%= request.getAttribute("error") %></p>
    <% } %>

    <form action="deposit" method="post">
        <label for="accountNo">Select Account:</label>
        <select id="accountNo" name="accountNo" required>
            <%
                List<Account> accounts = (List<Account>) request.getAttribute("accounts");
                if (accounts != null) {
                    for (Account account : accounts) {
            %>
            <option value="<%= account.getAccNo() %>"><%= account.getAccNo() %> (<%= account.getAccountType() %>)</option>
            <%
                    }
                }
            %>
        </select>
        <br><br>

        <label for="amount">Amount (LKR):</label>
        <input type="number" id="amount" name="amount" min="1" step="0.01" required>
        <br><br>

        <button type="submit">Deposit</button>
    </form>
</div>

</body>
</html>
