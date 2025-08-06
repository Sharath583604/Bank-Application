<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="in.com.dao.*,in.com.dto.*,java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Account Details - Cupcake Capital</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
    <style>
        :root {
            --navy: #18222c;
            --navy-dark: #19232b;
            --light-blue: #e6ecf2;
            --white: #fff;
            --shadow: 0 8px 32px rgba(24,34,44,0.12);
            --radius: 16px;
            --gradient: linear-gradient(135deg, #e6ecf2 0%, #f7faff 100%);
            --primary-accent: #a3bffa;
            --highlight: #f7e07a;
        }
        html, body {
            height: 100%;
        }
        body {
            font-family: 'Roboto', Arial, sans-serif;
            background: var(--gradient);
            margin: 0;
            padding: 0;
            color: var(--navy-dark);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
        }
        .navbar {
            background: #101a23;
            color: var(--light-blue);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 32px;
            height: 64px;
            box-shadow: 0 2px 8px rgba(24,34,44,0.08);
        }
        .navbar .logo {
            display: flex;
            align-items: center;
            font-size: 1.6rem;
            font-weight: 700;
            color: var(--light-blue);
            letter-spacing: 1px;
        }
        .navbar .logo img {
            width: 40px;
            margin-right: 12px;
        }
        .navbar nav a {
            color: var(--light-blue);
            text-decoration: none;
            margin-left: 32px;
            font-weight: 500;
            font-size: 1.08rem;
            transition: color 0.2s;
            letter-spacing: 0.5px;
        }
        .navbar nav a:hover {
            color: var(--primary-accent);
        }
        .main-content {
            flex: 1 0 auto;
            min-height: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            width: 100%;
        }
        .welcome-message {
            color: var(--navy-dark);
            font-size: 1.13rem;
            margin: 32px 0 18px 0;
            text-align: center;
            width: 100%;
            max-width: 700px;
        }
        .summary-card {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            border: 1.5px solid #e6ecf2;
            padding: 18px 32px;
            margin-bottom: 28px;
            max-width: 500px;
            width: 100%;
            display: flex;
            align-items: center;
            gap: 18px;
        }
        .summary-card i {
            font-size: 2.2rem;
            color: var(--navy);
        }
        .summary-details {
            display: flex;
            flex-direction: column;
        }
        .summary-details .summary-name {
            font-weight: 700;
            color: var(--navy);
            font-size: 1.15rem;
        }
        .summary-details .summary-balance {
            color: #2e7d32;
            font-size: 1.08rem;
            font-weight: 700;
        }
        .account-sections {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 22px 24px;
            width: 100%;
            max-width: 900px;
            margin: 0 auto 32px auto;
        }
        .account-card {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            border: 1.5px solid #e6ecf2;
            padding: 18px 20px;
            width: 100%;
            max-width: 100%;
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            transition: box-shadow 0.2s, transform 0.15s;
            min-height: 120px;
        }
        .account-card.highlight {
            background: var(--highlight);
            color: var(--navy-dark);
        }
        .account-card i {
            font-size: 1.5rem;
            color: var(--navy);
            margin-bottom: 8px;
        }
        .account-card .account-holder {
            font-size: 1.08rem;
            font-weight: 700;
            color: var(--navy-dark);
            margin-bottom: 4px;
            text-align: left;
        }
        .account-card .account-label {
            color: #4a5a6a;
            font-weight: 500;
            margin-bottom: 2px;
        }
        .account-card .account-number {
            background: var(--highlight);
            color: var(--navy-dark);
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 8px;
            font-size: 1.01rem;
            letter-spacing: 1px;
            margin-bottom: 4px;
        }
        .account-card .account-balance {
            font-size: 1.08rem;
            font-weight: 700;
            color: #2e7d32;
            margin-bottom: 4px;
        }
        .account-card .account-info {
            font-size: 0.98rem;
            margin-bottom: 2px;
            text-align: left;
        }
        .account-card .account-link {
            color: #2a5ad7;
            text-decoration: none;
            font-size: 0.98rem;
            word-break: break-all;
        }
        .account-card .account-link:hover {
            text-decoration: underline;
        }
        .account-card .desc {
            color: #4a5a6a;
            font-size: 0.93rem;
            margin-bottom: 0;
        }
        .transactions-section {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            border: 1.5px solid #e6ecf2;
            padding: 22px 18px;
            width: 100%;
            max-width: 900px;
            margin: 0 auto 32px auto;
        }
        .recent-transactions-title {
            font-size: 1.13rem;
            font-weight: 700;
            color: var(--navy);
            margin-bottom: 10px;
        }
        .transactions-table {
            width: 100%;
            border-collapse: collapse;
            background: var(--light-blue);
            border-radius: 10px;
            overflow: hidden;
            font-size: 0.98rem;
        }
        .transactions-table th, .transactions-table td {
            padding: 8px 6px;
            text-align: left;
        }
        .transactions-table th {
            background: #e0e7ef;
            color: var(--navy-dark);
            font-weight: 700;
        }
        .transactions-table tr:not(:last-child) td {
            border-bottom: 1px solid #e6ecf2;
        }
        .transactions-table tr:last-child td {
            border-bottom: none;
        }
        .tips-section {
            background: var(--light-blue);
            border-radius: 12px;
            box-shadow: 0 1px 4px rgba(24,34,44,0.06);
            max-width: 900px;
            margin: 0 auto 32px auto;
            padding: 18px 24px;
            color: var(--navy-dark);
            font-size: 0.98rem;
        }
        .tips-section strong {
            color: var(--navy);
        }
        .back-btn {
            display: block;
            margin: 0 auto 40px auto;
            color: var(--navy);
            background: var(--light-blue);
            border: 1px solid var(--navy);
            border-radius: 6px;
            padding: 8px 22px;
            text-decoration: none;
            font-weight: 500;
            font-size: 1rem;
            transition: background 0.2s, color 0.2s;
            box-shadow: 0 1px 4px rgba(24,34,44,0.06);
        }
        .back-btn:hover {
            background: var(--navy);
            color: var(--light-blue);
        }
        footer {
            background: #101a23;
            color: var(--light-blue);
            text-align: center;
            padding: 18px 0 12px 0;
            font-size: 1rem;
            letter-spacing: 0.5px;
            margin-top: 0;
        }
        @media (max-width: 900px) {
            .account-sections {
                grid-template-columns: 1fr;
                gap: 14px;
                max-width: 98vw;
            }
            .account-card, .transactions-section, .tips-section {
                max-width: 98vw;
                padding: 14px 6px;
            }
        }
        @media (max-width: 600px) {
            .navbar {
                flex-direction: column;
                height: auto;
                padding: 12px 8px;
            }
            .welcome-message {
                font-size: 1rem;
            }
        }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="logo">
            <img src="img/cupcake-logo.png" alt="Cupcake Capital Logo" />
            Cupcake Capital
        </div>
        <nav>
            <a href="index.html">Home</a>
            <a href="output.jsp">Banking</a>
        </nav>
    </div>
    <div class="main-content">
        <div class="welcome-message">
            Welcome back, <%= session.getAttribute("name") %>! Here's an overview of your account.
        </div>
        <div class="summary-card">
            <i class="fa-solid fa-wallet"></i>
            <div class="summary-details">
                <div class="summary-name">Account Summary</div>
                <div class="summary-balance"><%=session.getAttribute("balance") %>/-Rs</div>
            </div>
        </div>
        <div class="account-sections">
            <div class="account-card">
                <i class="fa-solid fa-user-circle"></i>
                <div class="account-holder"><%= session.getAttribute("name") %></div>
            </div>
            <div class="account-card highlight">
                <div class="account-label">Account Number</div>
                <div class="account-number"><%=session.getAttribute("account") %></div>
            </div>
            <div class="account-card">
                <div class="account-label">Email</div>
                <a href="mailto:+<%=session.getAttribute("email") %>+@email.com" class="account-link"><%=session.getAttribute("email") %></a>
            </div>
            <div class="account-card">
                <div class="account-label">Phone Number</div>
                <div class="account-info"><%=session.getAttribute("phone") %></div>
            </div>
            <div class="account-card">
                <div class="account-label">Balance</div>
                <div class="account-balance"><%=session.getAttribute("balance") %>/-Rs</div>
            </div>
        </div>
        <div class="transactions-section">
            <div class="recent-transactions-title">Recent Transactions</div>
            <table class="transactions-table">
                <thead>
                    <tr>
                    		<th>Txn id</th>
                        <th>Date</th>
                        <th>Description</th>
                        <th>Type</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <%
                String accno=(String)session.getAttribute("account");
                List<Transaction> txlist=DbInteraction.transactionDetails(accno);
                for(Transaction txn:txlist)
                {
                %>
                <tbody>
                    <tr>
                        <td><%= txn.getId() %></td>
                        <td><%= txn.getDate() %></td>
                       <td><%= txn.getDetails() %></td>
                        <td><%= txn.getType() %></td>
                        <td><%= txn.getStatus() %></td>
                    </tr>
                    
                </tbody>
                <%} %>
            </table>
        </div>
        <div class="tips-section">
            <h3>Tips for Managing Your Account</h3>
            <p>
                <strong>Keep track of your transactions:</strong> Regularly review your recent activity to ensure all transactions are authorized.
            </p>
            <p>
                <strong>Monitor your balance:</strong> Stay informed about your available funds and account status.
            </p>
            <p>
                <strong>Secure your account:</strong> Use strong, unique passwords and enable two-factor authentication for added security.
            </p>
        </div>
        <a href="banking.html" class="back-btn">&larr; Back</a>
    </div>
    <footer>
        &copy; 2024 Cupcake Capital. All rights reserved.
    </footer>
</body>
</html> 