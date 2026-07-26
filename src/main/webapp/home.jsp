<%@ page import="lk.jiat.ee.bank.entity.Account" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Dashboard | JTA Bank</title>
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

<div class="container">
    <div class="dashboard-header">
        <h1>Welcome, <span style="color: var(--accent-color);">${sessionScope.userName}</span></h1>
        <a href="create-account" class="btn" style="width: auto;">+ Open New Account</a>
    </div>

    <div class="glass-card">
        <h2 style="font-weight: 500; margin-bottom: 1rem;">Your Accounts Portfolio</h2>

        <%
            List<Account> accounts = (List<Account>) request.getAttribute("accounts");

            if (accounts == null || accounts.isEmpty()) { 
        %>
            <div class="text-center mt-4">
                <p style="color: var(--text-secondary); margin-bottom: 1.5rem;">You don't have any active accounts.</p>
                <a href="create-account" class="btn" style="width: auto;">Create Your First Account</a>
            </div>
        <%
            } else {
        %>
            <div class="accounts-grid">
        <%
                for (Account account : accounts) {
        %>
                <div class="account-card">
                    <div class="account-number"><%= account.getAccNo() %></div>
                    <div class="account-type"><%= account.getAccountType() %> ACCOUNT</div>
                    <div class="account-balance">LKR <%= String.format("%,.2f", account.getBalance()) %></div>
                    <a href="history?accountNo=<%=account.getAccNo()%>" class="custom-link">View Transaction History &rarr;</a>
                </div>
        <%
                }
        %>
            </div>
        <%
            }
        %>
    </div>
</div>

</body>
</html>
