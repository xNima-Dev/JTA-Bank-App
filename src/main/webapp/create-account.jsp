<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Create Account | JTA Bank</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <a href="dashboard">Dashboard</a>
    <a href="deposit">Deposit</a>
    <a href="withdraw">Withdraw</a>
    <a href="transfer">Transfer</a>
    <a href="create-account">New Account</a>
    <a href="logout">Logout</a>
</nav>

<div class="container auth-container">
    <div class="glass-card" style="max-width: 500px; width: 100%;">
        <h1 class="card-title">Open New Account</h1>

        <%if (request.getAttribute("error") != null) { %>
            <div class="error-msg"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="create-account" method="post">
            <div class="form-group">
                <label for="accountType">Select Account Type</label>
                <select id="accountType" name="accountType" class="form-control" required>
                    <option value="SERVINGS">Savings Account</option>
                    <option value="CURRENT">Current Account</option>
                </select>
            </div>

            <div class="form-group">
                <label for="openingBalance">Initial Deposit Amount (LKR)</label>
                <input type="number" id="openingBalance" name="openingBalance" class="form-control" min="0" step="0.01" required placeholder="0.00">
            </div>

            <button type="submit" class="btn mt-4">Create Account</button>
        </form>
    </div>
</div>

</body>
</html>
