<%@ page import="lk.jiat.ee.bank.entity.Account" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Transfer | JTA Bank</title>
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
        <h1 class="card-title">Transfer Funds</h1>

        <%if (request.getAttribute("error") != null) { %>
            <div class="error-msg"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="transfer" method="post">
            <div class="form-group">
                <label for="sourceAccountNo">From Account</label>
                <select id="sourceAccountNo" name="sourceAccountNo" class="form-control" required>
                    <%
                        List<Account> accounts = (List<Account>) request.getAttribute("accounts");
                        if (accounts != null) {
                            for (Account account : accounts) {
                    %>
                    <option value="<%= account.getAccNo() %>"><%= account.getAccNo() %> - Bal: LKR <%= account.getBalance() %></option>
                    <%
                            }
                        }
                    %>
                </select>
            </div>

            <div class="form-group">
                <label for="destinationAccountNo">To Account Number</label>
                <input type="text" id="destinationAccountNo" name="destinationAccountNo" class="form-control" required placeholder="Enter recipient account number">
            </div>

            <div class="form-group">
                <label for="amount">Transfer Amount (LKR)</label>
                <input type="number" id="amount" name="amount" class="form-control" min="1" step="0.01" required placeholder="0.00">
            </div>

            <button type="submit" class="btn mt-4">Confirm Transfer</button>
        </form>
    </div>
</div>

</body>
</html>
