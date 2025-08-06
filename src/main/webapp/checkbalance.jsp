<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="in.com.dao.*,in.com.dto.*,java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Check Balance - Cupcake Capital</title>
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
            --success: #2e7d32;
            --error: #c62828;
            --pink: #e75480;
            --black: #222;
        }
        body {
            font-family: 'Roboto', Arial, sans-serif;
            background: linear-gradient(120deg, #f6faff 0%, #e9f0fb 100%);
            margin: 0;
            padding: 0;
        }
        .header {
            background: var(--navy);
            color: var(--light-blue);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 36px;
            height: 64px;
            box-shadow: 0 2px 8px rgba(24,34,44,0.08);
        }
        .header .logo {
            display: flex;
            align-items: center;
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--light-blue);
            letter-spacing: 1px;
        }
        .header .logo i {
            margin-right: 10px;
            font-size: 1.7rem;
        }
        
        .header nav a {
            color: var(--light-blue);
            text-decoration: none;
            margin-left: 32px;
            font-weight: 500;
            font-size: 1.08rem;
            transition: color 0.2s;
        }
        .header nav a:hover {
            color: var(--primary-accent);
        }
        .hero {
            width: 100vw;
            color: var(--black);
            padding: 36px 0 28px 0;
            text-align: center;
            margin-bottom: 0;
            box-shadow: 0 4px 24px rgba(24,34,44,0.10);
        }
        .hero h1 {
            font-size: 2.2rem;
            font-weight: 900;
            margin: 0 0 8px 0;
            letter-spacing: 1px;
        }
        .hero p {
            font-size: 1.18rem;
            font-weight: 400;
            margin: 0;
            opacity: 0.95;
        }
        .main-content {
            width: 100vw;
            max-width: 1300px;
            margin: 0 auto;
            padding: 32px 0 0 0;
            display: flex;
            flex-direction: row;
            gap: 40px;
            align-items: flex-start;
            min-height: 70vh;
        }
        .main-left, .main-right {
            flex: 1;
            min-width: 0;
        }
        .balance-card {
            background: #fff;
 
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(24,34,44,0.10);
            padding: 32px 32px 24px 32px;
            margin-bottom: 24px;
        }
        .balance-card h2 {
            color: var(--navy);
            font-size: 1.35rem;
            margin-bottom: 18px;
            font-weight: 800;
        }
        .balance-amount {
            font-size: 2.3rem;
            font-weight: 900;
            color: var(--success);
            margin-bottom: 18px;
        }
        .btn-refresh {
            background: var(--navy);
            color: var(--light-blue);
            border: none;
            border-radius: 6px;
            padding: 10px 24px;
            font-size: 1.08rem;
            font-weight: 700;
            cursor: pointer;
            margin-top: 8px;
            margin-bottom: 0;
            box-shadow: 0 1px 4px rgba(24,34,44,0.06);
            transition: background 0.2s, color 0.2s;
        }
        .btn-refresh:disabled {
            opacity: 0.7;
            cursor: not-allowed;
        }
        .tips-card, .faq-card {
            background: #f6faff;
            border-radius: 10px;
            box-shadow: 0 1px 6px rgba(24,34,44,0.06);
            padding: 22px 22px 14px 22px;
            margin-bottom: 18px;
        }
        .tips-card h3, .faq-card h3 {
            color: var(--navy);
            font-size: 1.08rem;
            font-weight: 700;
            margin-bottom: 10px;
        }
        .tips-card ul {
            margin: 0 0 0 18px;
            padding: 0;
        }
        .tips-card li {
            margin-bottom: 6px;
            font-size: 0.98rem;
        }
        .faq-card p {
            margin: 0 0 8px 0;
            font-size: 0.98rem;
        }
        .recent-card {
            background: #fff;
            width:108%;
            border-radius: 10px;
            box-shadow: 0 1px 6px rgba(24,34,44,0.06);
            padding: 18px 18px 14px 22px;
            margin-bottom: 18px;
        }
        .recent-card h3 {
            color: var(--navy);
            font-size: 1.08rem;
            font-weight: 700;
            margin-bottom: 10px;
        }
        .recent-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.98rem;
        }
        .recent-table th, .recent-table td {
            padding: 8px 6px;
            text-align: left;
        }
        .recent-table th {
            color: var(--navy);
            font-weight: 700;
            border-bottom: 2px solid #e6ecf2;
        }
        .recent-table td {
            border-bottom: 1px solid #e6ecf2;
        }
        .security-card {
            background: #fffbe6;
            color: #bfa100;
            border: 1px solid #bfa100;
            border-radius: 8px;
            padding: 14px 18px;
            font-size: 1rem;
            margin-bottom: 18px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .security-card i {
            font-size: 1.2rem;
        }
        .footer {
            background: #101a23;
            color: var(--light-blue);
            text-align: center;
            padding: 18px 0 12px 0;
            font-size: 1rem;
            letter-spacing: 0.5px;
            margin-top: 0;
        }
        @media (max-width: 900px) {
            .main-content {
                flex-direction: column;
                gap: 24px;
                max-width: 99vw;
                padding: 18px 0 0 0;
            }
            .main-left, .main-right {
                max-width: 99vw;
            }
        }
         .logo img {
            width: 38px;
            margin-right: 10px;
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="logo"><img src="img/cupcake-logo.png" alt="Cupcake Capital Logo" />Cupcake Capital</div>
        <nav>
            <a href="index.html">Home</a>
            <a href="output.jsp">Banking</a>
        </nav>
    </div>
    <div class="hero">
        <h1>Check Balance</h1>
        <p>View your current account balance and recent activity.</p>
    </div>
    <div class="main-content">
        <div class="main-left">
            <div class="balance-card">
                <h2>Current Balance</h2>
                <div class="balance-amount" id="balanceAmount"><%=session.getAttribute("balance") %></div>
                <button class="btn-refresh" id="btnRefresh" type="button">Refresh</button>
            </div>
            <div class="tips-card">
                <h3>Balance Tips</h3>
                <ul>
                    <li>Check your balance regularly to manage your finances.</li>
                    <li>Contact support if you notice any discrepancies.</li>
                </ul>
            </div>
            <div class="faq-card">
                <h3>Frequently Asked Questions</h3>
                <p><b>How often is my balance updated?</b> Your balance is updated in real time.</p>
                <p><b>What should I do if my balance is incorrect?</b> Contact support immediately.</p>
            </div>
        </div>
        <div class="main-right">
            <div class="recent-card">
                <h3>Recent Balance Checks</h3>
                <table class="recent-table">
                    <thead>
                        <tr><th>Date</th><th>Amount</th><th>Type</th><th>Status</th></tr>
                    </thead>
                    <%
                String accno=(String)session.getAttribute("account");
                List<Transaction> txlist=DbInteraction.transactionDetails(accno);
                for(Transaction txn:txlist)
                {
                %>
                <tbody>
                    <tr>
                    
                        <td><%= txn.getDate() %></td>
                       <td><%= txn.getDetails() %></td>
                        <td><%= txn.getType() %></td>
                        <td><%= txn.getStatus() %></td>
                    </tr>
                    
                </tbody>
                <%} %>
                </table>
            </div>
            <div class="security-card">
                <i class="fa-solid fa-shield-halved"></i>
                Your balance information is protected and confidential.
            </div>
        </div>
    </div>
    <div class="footer">
        &copy; 2024 Cupcake Capital. All rights reserved. | <a href="#" style="color:#a3bffa; text-decoration:underline;">Privacy Policy</a> | <a href="#" style="color:#a3bffa; text-decoration:underline;">Terms</a> | <a href="#" style="color:#a3bffa; text-decoration:underline;">Contact</a>
    </div>
</body>
</html> 