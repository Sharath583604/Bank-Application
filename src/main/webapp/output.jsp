<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Banking - Cupcake Capital</title>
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
        .user-info-card {
            display: flex;
            align-items: center;
            gap: 16px;
            background: var(--light-blue);
            border-radius: 10px;
            padding: 14px 18px;
            margin: 40px 0 18px 0;
            box-shadow: 0 1px 4px rgba(24,34,44,0.06);
            max-width: 440px;
            width: 100%;
        }
        .user-info-card i {
            font-size: 2.1rem;
            color: var(--navy);
        }
        .user-info-details {
            display: flex;
            flex-direction: column;
        }
        .user-info-details .user-name {
            font-weight: 700;
            color: var(--navy);
            font-size: 1.1rem;
        }
        .user-info-details .user-email {
            color: #4a5a6a;
            font-size: 0.98rem;
        }
        .welcome-message {
            color: var(--navy-dark);
            font-size: 1.08rem;
            margin-bottom: 10px;
            text-align: center;
            width: 100%;
            max-width: 600px;
        }
        h2 {
            color: var(--navy);
            text-align: center;
            margin: 18px 0 10px 0;
            font-size: 2rem;
            letter-spacing: 1px;
        }
        .desc {
            color: #4a5a6a;
            text-align: center;
            font-size: 1.01rem;
            margin-bottom: 24px;
            width: 100%;
            max-width: 600px;
        }
        .banking-actions {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 32px 24px;
            width: 100%;
            max-width: 1000px;
            margin-bottom: 48px;
        }
        .banking-action-card {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            border: 1.5px solid #e6ecf2;
            padding: 28px 32px;
            min-width: 220px;
            max-width: 260px;
            flex: 1 1 220px;
            display: flex;
            flex-direction: column;
            align-items: center;
            transition: box-shadow 0.2s, transform 0.15s;
        }
        .banking-action-card:hover {
            box-shadow: 0 8px 32px rgba(24,34,44,0.18);
            transform: translateY(-2px) scale(1.03);
        }
        .banking-action-card i {
            font-size: 2.1rem;
            color: var(--navy);
            margin-bottom: 12px;
        }
        .banking-action-title {
            font-size: 1.15rem;
            font-weight: 700;
            color: var(--navy-dark);
            margin-bottom: 8px;
            text-align: center;
        }
        .banking-action-desc {
            color: #4a5a6a;
            font-size: 0.98rem;
            text-align: center;
            margin-bottom: 18px;
        }
        .banking-link {
            display: inline-block;
            background: var(--light-blue);
            color: var(--navy-dark);
            border: none;
            border-radius: 8px;
            padding: 10px 28px;
            font-size: 1rem;
            font-weight: 600;
            text-align: center;
            text-decoration: none;
            box-shadow: 0 2px 8px rgba(24,34,44,0.04);
            transition: background 0.2s, color 0.2s, box-shadow 0.2s, transform 0.15s;
        }
        .banking-link:hover {
            background: var(--primary-accent);
            color: var(--navy);
            box-shadow: 0 4px 16px rgba(24,34,44,0.10);
            transform: translateY(-2px) scale(1.03);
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
            .banking-actions {
                gap: 18px 8px;
            }
            .banking-action-card {
                min-width: 160px;
                max-width: 98vw;
                padding: 18px 8px;
            }
        }
        .navbar .logo img {
            width: 38px;
            margin-right: 10px;
        }
        @media (max-width: 600px) {
            .navbar {
                flex-direction: column;
                height: auto;
                padding: 12px 8px;
            }
            .user-info-card {
                max-width: 98vw;
            }
            h2 {
                font-size: 1.2rem;
            }
            .banking-actions {
                flex-direction: column;
                gap: 14px;
                max-width: 98vw;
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
        </nav>
    </div>
    <div class="main-content">
        <div class="user-info-card">
            <i class="fa-solid fa-user-circle"></i>
            <div class="user-info-details">
            
                <span class="user-name"><%=session.getAttribute("name") %></span>
                
            </div>
        </div>
        <h2>Banking Services</h2>
        <div class="desc">Access all your essential banking features in one place. Select an option below to view details, make transactions, or check your account status.</div>
        <div class="banking-actions">
            <div class="banking-action-card">
                <i class="fa-solid fa-id-card"></i>
                <div class="banking-action-title">Account Details</div>
                <div class="banking-action-desc">View your account information, holder name, and more.</div>
                <a href="accountdetails.jsp" class="banking-link" >Go to Details</a>
            </div>
            <div class="banking-action-card">
                <i class="fa-solid fa-money-bill-wave"></i>
                <div class="banking-action-title">Withdraw</div>
                <div class="banking-action-desc">Withdraw funds securely from your account.</div>
                <a href="withdraw.jsp" class="banking-link">Withdraw</a>
            </div>
            <div class="banking-action-card">
                <i class="fa-solid fa-piggy-bank"></i>
                <div class="banking-action-title">Deposit</div>
                <div class="banking-action-desc">Deposit money into your account instantly.</div>
                <a href="deposit.jsp" class="banking-link">Deposit</a>
            </div>
            <div class="banking-action-card">
                <i class="fa-solid fa-wallet"></i>
                <div class="banking-action-title">Check Balance</div>
                <div class="banking-action-desc">See your current account balance in real time.</div>
                <a href="checkbalance.jsp" class="banking-link">Check Balance</a>
            </div>
            <div class="banking-action-card">
                <i class="fa-solid fa-list"></i>
                <div class="banking-action-title">Transaction Details</div>
                <div class="banking-action-desc">Review your recent transactions and history.</div>
                <a href="transaction.jsp" class="banking-link">View Transactions</a>
            </div>
        </div>
        <a href="index.html" class="back-btn">&larr; Back</a>
    </div>
    <footer>
        &copy; 2024 Cupcake Capital. All rights reserved.
    </footer>
</body>
</html> 
