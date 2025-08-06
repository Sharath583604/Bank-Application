<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - Cupcake Capital Bank</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
    <style>
        :root {
            --admin-navy: #1a1a2e;
            --admin-dark: #16213e;
            --admin-blue: #0f3460;
            --admin-accent: #e94560;
            --admin-light: #f8f9fa;
            --admin-white: #ffffff;
            --admin-shadow: 0 8px 32px rgba(15, 52, 96, 0.15);
            --admin-radius: 16px;
        }
        
        body {
            background: linear-gradient(135deg, var(--admin-navy) 0%, var(--admin-dark) 50%, var(--admin-blue) 100%);
            font-family: 'Roboto', Arial, sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            margin: 0;
        }
        
        .admin-container {
            background: var(--admin-white);
            max-width: 450px;
            width: 100%;
            border-radius: var(--admin-radius);
            box-shadow: var(--admin-shadow);
            padding: 40px 35px;
            position: relative;
            overflow: hidden;
        }
        
        .admin-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--admin-accent), var(--admin-blue));
        }
        
        .admin-header {
            text-align: center;
            margin-bottom: 35px;
        }
        
        .admin-logo {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 20px;
        }
        
        .admin-logo img {
            width: 45px;
            height: 45px;
            margin-right: 12px;
        }
        
        .admin-logo span {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--admin-navy);
        }
        
        .admin-title {
            font-size: 1.5rem;
            font-weight: 600;
            color: var(--admin-navy);
            margin-bottom: 8px;
        }
        
        .admin-subtitle {
            font-size: 0.95rem;
            color: #6c757d;
            font-weight: 400;
        }
        
        .admin-form {
            margin-top: 30px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: var(--admin-navy);
            font-weight: 500;
            font-size: 0.95rem;
        }
        
        .form-group input {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e1e5e9;
            border-radius: 8px;
            font-size: 1rem;
            background: var(--admin-light);
            color: var(--admin-navy);
            transition: all 0.3s ease;
            box-sizing: border-box;
        }
        
        .form-group input:focus {
            outline: none;
            border-color: var(--admin-blue);
            background: var(--admin-white);
            box-shadow: 0 0 0 3px rgba(15, 52, 96, 0.1);
        }
        
        .form-group input::placeholder {
            color: #6c757d;
            font-style: italic;
        }
        
        .admin-btn {
            width: 100%;
            background: linear-gradient(135deg, var(--admin-blue) 0%, var(--admin-dark) 100%);
            color: var(--admin-white);
            border: none;
            border-radius: 8px;
            padding: 16px 0;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-top: 10px;
        }
        
        .admin-btn:hover {
            background: linear-gradient(135deg, var(--admin-dark) 0%, var(--admin-navy) 100%);
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(15, 52, 96, 0.3);
        }
        
        .admin-btn:active {
            transform: translateY(0);
        }
        
        .security-notice {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 6px;
            padding: 12px;
            margin-top: 20px;
            font-size: 0.85rem;
            color: #856404;
            text-align: center;
        }
        
        .back-link {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: var(--admin-blue);
            text-decoration: none;
            font-weight: 500;
            font-size: 0.9rem;
            transition: color 0.2s;
        }
        
        .back-link:hover {
            color: var(--admin-accent);
            text-decoration: underline;
        }
        
        .error-message {
            background: #f8d7da;
            border: 1px solid #f5c6cb;
            border-radius: 6px;
            padding: 12px;
            margin-bottom: 20px;
            color: #721c24;
            font-size: 0.9rem;
            display: none;
        }
        
        .success-message {
            background: #d4edda;
            border: 1px solid #c3e6cb;
            border-radius: 6px;
            padding: 12px;
            margin-bottom: 20px;
            color: #155724;
            font-size: 0.9rem;
            display: none;
        }
        
        @media (max-width: 480px) {
            .admin-container {
                padding: 30px 25px;
                margin: 10px;
            }
            
            .admin-logo span {
                font-size: 1.5rem;
            }
            
            .admin-title {
                font-size: 1.3rem;
            }
            
            .form-group input {
                padding: 12px 14px;
                font-size: 0.95rem;
            }
            
            .admin-btn {
                padding: 14px 0;
                font-size: 1rem;
            }
        }
        
        /* Loading state */
        .admin-btn.loading {
            background: #6c757d;
            cursor: not-allowed;
        }
        
        .admin-btn.loading::after {
            content: '';
            display: inline-block;
            width: 16px;
            height: 16px;
            border: 2px solid #ffffff;
            border-radius: 50%;
            border-top-color: transparent;
            animation: spin 1s linear infinite;
            margin-left: 8px;
        }
        
        @keyframes spin {
            to {
                transform: rotate(360deg);
            }
        }
    </style>
</head>
<body>
    <div class="admin-container">
        <div class="admin-header">
            <div class="admin-logo">
                <img src="cupcake-logo.png" alt="Cupcake Capital Logo" />
                <span>Cupcake Capital</span>
            </div>
            <h1 class="admin-title">Administrator Access</h1>
            <p class="admin-subtitle">Secure login for bank administrators</p>
        </div>
        
        <div class="error-message" id="errorMessage"></div>
        <div class="success-message" id="successMessage"></div>
        
        <form class="admin-form" id="adminLoginForm" action="admin" method="post">
            <div class="form-group">
                <label for="adminUsername">Administrator ID</label>
                <input 
                    type="text" 
                    id="adminUsername" 
                    name="adminUsername" 
                    required 
                    placeholder="Enter your administrator ID"
                    autocomplete="username"
                />
            </div>
            
            <div class="form-group">
                <label for="adminPassword">Password</label>
                <input 
                    type="password" 
                    id="adminPassword" 
                    name="adminPassword" 
                    required 
                    placeholder="Enter your password"
                    autocomplete="current-password"
                />
            </div>
            
            <button type="submit" class="admin-btn" id="loginBtn">
                Access Admin Panel
            </button>
        </form>
        
        <div class="security-notice">
            <strong>Security Notice:</strong> This is a restricted area. Unauthorized access attempts will be logged and reported.
        </div>
        
        <a href="index.html" class="back-link">← Back to Main Site</a>
    </div>

    
</body>
</html> 