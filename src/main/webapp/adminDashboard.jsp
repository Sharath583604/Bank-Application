<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="in.com.dao.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Cupcake Capital Bank</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Roboto', Arial, sans-serif;
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            color: #333;
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(15, 52, 96, 0.15);
            overflow: hidden;
        }
        
        /* Header */
        .header {
            background: #0f3460;
            color: white;
            padding: 20px 30px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        
        .logo {
            display: flex;
            align-items: center;
            font-size: 1.5rem;
            font-weight: 700;
        }
        
        .logo img {
            width: 40px;
            height: 40px;
            margin-right: 12px;
        }
        
        .admin-info {
            text-align: right;
        }
        
        .admin-name {
            font-weight: 600;
            font-size: 1.1rem;
        }
        
        .admin-role {
            font-size: 0.9rem;
            opacity: 0.8;
        }
        
        /* Navigation */
        .nav {
            background: #f8f9fa;
            padding: 15px 30px;
            border-bottom: 1px solid #e9ecef;
        }
        
        .nav-links {
            display: flex;
            gap: 20px;
            justify-content: center;
        }
        
        .nav-link {
            padding: 10px 20px;
            background: #0f3460;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 500;
            transition: background 0.2s;
        }
        
        .nav-link:hover {
            background: #16213e;
        }
        
        /* Main Content */
        .main-content {
            padding: 40px;
            text-align: center;
        }
        
        .page-title {
            font-size: 2.5rem;
            font-weight: 700;
            color: #0f3460;
            margin-bottom: 40px;
        }
        
        /* Dashboard Cards */
        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 30px;
            margin-bottom: 40px;
        }
        
        .card {
            background: #f8f9fa;
            border-radius: 12px;
            padding: 30px;
            text-align: center;
            border: 1px solid #e9ecef;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(15, 52, 96, 0.2);
        }
        
        .card-icon {
            font-size: 3rem;
            margin-bottom: 15px;
        }
        
        .card-value {
            font-size: 2.5rem;
            font-weight: 700;
            color: #0f3460;
            margin-bottom: 10px;
        }
        
        .card-title {
            font-size: 1.1rem;
            color: #6c757d;
            font-weight: 500;
        }
        
        /* Welcome Message */
        .welcome-message {
            background: #e3f2fd;
            border-radius: 8px;
            padding: 30px;
            margin-top: 40px;
            border-left: 4px solid #0f3460;
        }
        
        .welcome-title {
            font-size: 1.5rem;
            font-weight: 600;
            color: #0f3460;
            margin-bottom: 15px;
        }
        
        .welcome-text {
            font-size: 1.1rem;
            color: #333;
            line-height: 1.6;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .dashboard-cards {
                grid-template-columns: 1fr;
            }
            
            .header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
            
            .admin-info {
                text-align: center;
            }
            
            .nav-links {
                flex-direction: column;
                align-items: center;
            }
            
            .main-content {
                padding: 20px;
            }
            
            .page-title {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <div class="logo">
                <img src="img/cupcake-logo.png" alt="Cupcake Capital Logo" />
                Cupcake Capital
            </div>
            <div class="admin-info">
                <div class="admin-name">Administrator</div>
                <div class="admin-role">System Admin</div>
            </div>
        </div>

        <!-- Navigation -->
        <div class="nav">
            <div class="nav-links">
                <a href="adminviewaccount.jsp" class="nav-link">Account Details</a>
                <a href="transaction-details.html" class="nav-link">Transaction Details</a>
            </div>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <h1 class="page-title">Admin Dashboard</h1>
            <%DbInteraction dao=new DbInteraction();
            int count =dao.totalAccounts();%>
            <!-- Dashboard Cards -->
            <div class="dashboard-cards">
                <div class="card">
                    <div class="card-icon">👥</div>
                    <div class="card-value"><%= count%></div>
                    <div class="card-title">Total Accounts</div>
                </div>
                <% int transcount=dao.totalTransaction(); %>
                <div class="card">
                    <div class="card-icon">💳</div>
                    <div class="card-value"><%=transcount %></div>
                    <div class="card-title">Total Transactions</div>
                </div>
                <% int totalamount=dao.totalAmount(); %>
                <div class="card">
                    <div class="card-icon">💰</div>
                    <div class="card-value">Rs. <%=totalamount %></div>
                    <div class="card-title">Total Balance</div>
                </div>
            </div>
            <a href="index.html" class="back-link">← Back to Main Site</a>
            <!-- Welcome Message -->
            <div class="welcome-message">
                <div class="welcome-title">Welcome to Cupcake Capital Admin Dashboard</div>
                <div class="welcome-text">
                    This dashboard provides an overview of your bank's key metrics. Use the navigation above to access detailed account and transaction information. All data is updated in real-time to ensure you have the most current information for decision-making.
                </div>
            </div>
        </div>
    </div>
</body>
</html> 