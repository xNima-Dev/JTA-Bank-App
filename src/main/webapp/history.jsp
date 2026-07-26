<%@ page import="lk.jiat.ee.bank.entity.Transaction" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Transaction History | JTA Bank</title>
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
        <h1>Transaction History</h1>
        <a href="dashboard" class="btn btn-secondary" style="width: auto;">&larr; Back to Dashboard</a>
    </div>

    <div class="glass-card">
        <h2 style="font-weight: 500; margin-bottom: 1rem;">Account: <span style="color: var(--accent-color);"><%= request.getAttribute("accountNo") %></span></h2>

        <%if (request.getAttribute("error") != null) { %>
            <div class="error-msg"><%= request.getAttribute("error") %></div>
        <% } %>

        <%
            List<Transaction> transactions = (List<Transaction>) request.getAttribute("transactions");
            if (transactions == null || transactions.isEmpty()) {
        %>
            <div class="text-center mt-4">
                <p style="color: var(--text-secondary);">No transactions found for this account.</p>
            </div>
        <%
            } else {
        %>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Date & Time</th>
                            <th>Type</th>
                            <th>Amount (LKR)</th>
                            <th>Related Account</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
                            for (Transaction tx : transactions) {
                                String typeColor = tx.getType().name().equals("DEPOSIT") || tx.getType().name().equals("TRANSFER_IN") ? "var(--success-color)" : "var(--error-color)";
                                String amountPrefix = tx.getType().name().equals("DEPOSIT") || tx.getType().name().equals("TRANSFER_IN") ? "+" : "-";
                        %>
                        <tr>
                            <td style="color: var(--text-secondary);">#<%= tx.getId() %></td>
                            <td><%= tx.getTimestamp() != null ? tx.getTimestamp().format(formatter) : "N/A" %></td>
                            <td><span style="background: rgba(255,255,255,0.1); padding: 0.2rem 0.6rem; border-radius: 4px; font-size: 0.85rem;"><%= tx.getType() %></span></td>
                            <td style="color: <%= typeColor %>; font-weight: 600;"><%= amountPrefix %> <%= String.format("%,.2f", tx.getAmount()) %></td>
                            <td style="color: var(--text-secondary);"><%= tx.getRelatedAccountNo() != null ? tx.getRelatedAccountNo() : "-" %></td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        <%
            }
        %>
    </div>
</div>

</body>
</html>
