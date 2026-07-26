<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>JTA Bank | Create Account</title>
</head>
<body>

<nav>
    <a href="dashboard">Dashboard</a>
    <a href="deposit">Deposit</a>
    <a href="withdraw">Withdraw</a>
    <a href="transfer">Transfer</a>
    <a href="create-account">New Account</a>
    <a href="logout">Logout</a>
</nav>

<div>
    <h1>Create New Bank Account</h1>

    <%if (request.getAttribute("error") != null) { %>
        <p style="color: red"><%= request.getAttribute("error") %></p>
    <% } %>

    <form action="create-account" method="post">
        <label for="accountType">Account Type:</label>
        <select id="accountType" name="accountType" required>
            <!-- Note: Misspelled SERVINGS used because that's what backend AccountType uses -->
            <option value="SERVINGS">Savings (SERVINGS)</option>
            <option value="CURRENT">Current</option>
        </select>
        <br><br>

        <label for="openingBalance">Initial Deposit (LKR):</label>
        <input type="number" id="openingBalance" name="openingBalance" min="0" step="0.01" required>
        <br><br>

        <button type="submit">Create Account</button>
    </form>
</div>

</body>
</html>
