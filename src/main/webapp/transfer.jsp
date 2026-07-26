<%@ page import="lk.jiat.ee.bank.entity.Account" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>JTA Bank | Transfer</title>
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
    <h1>Transfer Money</h1>

    <%if (request.getAttribute("error") != null) { %>
        <p style="color: red"><%= request.getAttribute("error") %></p>
    <% } %>

    <form action="transfer" method="post">
        <label for="sourceAccountNo">From Account:</label>
        <select id="sourceAccountNo" name="sourceAccountNo" required>
            <%
                List<Account> accounts = (List<Account>) request.getAttribute("accounts");
                if (accounts != null) {
                    for (Account account : accounts) {
            %>
            <option value="<%= account.getAccNo() %>"><%= account.getAccNo() %> (<%= account.getAccountType() %>) - Bal: LKR <%= account.getBalance() %></option>
            <%
                    }
                }
            %>
        </select>
        <br><br>

        <label for="destinationAccountNo">To Account Number:</label>
        <input type="text" id="destinationAccountNo" name="destinationAccountNo" required>
        <br><br>

        <label for="amount">Amount (LKR):</label>
        <input type="number" id="amount" name="amount" min="1" step="0.01" required>
        <br><br>

        <button type="submit">Transfer</button>
    </form>
</div>

</body>
</html>
