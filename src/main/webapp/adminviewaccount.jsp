<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="in.com.dao.*,in.com.dto.*,java.util.*" %>
	
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View All Accounts - Cupcake Capital Bank</title>
<link
	href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;600;700&display=swap"
	rel="stylesheet">
	  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
	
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
	max-width: 1400px;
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

.nav-link.active {
	background: #16213e;
}

/* Main Content */
.main-content {
	padding: 30px;
}

.page-title {
	font-size: 2.2rem;
	font-weight: 700;
	color: #0f3460;
	margin-bottom: 30px;
	text-align: center;
}

.page-subtitle {
	text-align: center;
	color: #6c757d;
	font-size: 1.1rem;
	margin-bottom: 30px;
}

/* Search and Filter */
.search-filter {
	display: flex;
	gap: 15px;
	margin-bottom: 25px;
	align-items: center;
	flex-wrap: wrap;
	background: #f8f9fa;
	padding: 20px;
	border-radius: 8px;
	border: 1px solid #e9ecef;
}

.search-input {
	flex: 1;
	padding: 12px 15px;
	border: 1px solid #dee2e6;
	border-radius: 6px;
	font-size: 0.9rem;
	min-width: 100px;
}

.search-input:focus {
	outline: none;
	border-color: #0f3460;
	box-shadow: 0 0 0 3px rgba(15, 52, 96, 0.1);
}

.search-btn {
	padding: 12px 24px;
	background: #0f3460;
	color: white;
	border: none;
	border-radius: 6px;
	font-size: 0.9rem;
	font-weight: 500;
	cursor: pointer;
	transition: background 0.2s;
}

.search-btn:hover {
	background: #16213e;
}

/* Stats Cards */
.stats-cards {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 20px;
	margin-bottom: 30px;
}

.stat-card {
	background: #f8f9fa;
	border-radius: 8px;
	padding: 20px;
	text-align: center;
	border: 1px solid #e9ecef;
}

.stat-value {
	font-size: 1.8rem;
	font-weight: 700;
	color: #0f3460;
	margin-bottom: 5px;
}

.stat-label {
	font-size: 0.9rem;
	color: #6c757d;
	font-weight: 500;
}

/* Table */
.table-container {
	background: #f8f9fa;
	border-radius: 8px;
	padding: 20px;
	border: 1px solid #e9ecef;
	overflow-x: auto;
}

.table {
	width: 100%;
	border-collapse: collapse;
	background: white;
	border-radius: 6px;
	overflow: hidden;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.table th {
	background: #0f3460;
	color: white;
	padding: 15px 12px;
	text-align: left;
	font-weight: 600;
	font-size: 0.9rem;
}

.table td {
	padding: 12px;
	border-bottom: 1px solid #e9ecef;
	font-size: 0.9rem;
}

.table tr:hover {
	background: #f8f9fa;
}

.status-badge {
	padding: 6px 12px;
	border-radius: 20px;
	font-size: 0.8rem;
	font-weight: 500;
	text-transform: capitalize;
	display: inline-block;
	text-align: center;
	min-width: 80px;
}

.status-active {
	background: #d4edda;
	color: #155724;
}

.status-pending {
	background: #fff3cd;
	color: #856404;
}

.status-suspended {
	background: #f8d7da;
	color: #721c24;
}

.status-inactive {
	background: #e9ecef;
	color: #6c757d;
}

/* Responsive Design */
@media ( max-width : 1200px) {
	.stats-cards {
		grid-template-columns: repeat(2, 1fr);
	}
}

@media ( max-width : 768px) {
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
	.search-filter {
		flex-direction: column;
		align-items: stretch;
	}
	.stats-cards {
		grid-template-columns: 1fr;
	}
	.table-container {
		padding: 10px;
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
				<a href="adminDashboard.jsp" class="nav-link">Dashboard</a> <a
					href="adminviewaccount.jsp" class="nav-link active">View All
					Accounts</a> <a href="view-all-transactions.html" class="nav-link">View
					All Transactions</a>
			</div>
		</div>

		<!-- Main Content -->
		<div class="main-content">
			<h1 class="page-title">View All Accounts</h1>
			<p class="page-subtitle">Complete overview of all bank accounts
				and customer information</p>
			<%DbInteraction dao=new DbInteraction();
            int count =dao.totalAccounts();%>
			<!-- Stats Cards -->
			<div class="stats-cards">
				<div class="stat-card">
					<div class="stat-value"><%= count%></div>
					<div class="stat-label">Total Accounts</div>
				</div>

			</div>

			<!-- Search and Filter -->
			<form class="search-filter" method="post" action="search">
				<input type="text" class="search-input" name="searchTerm"
					placeholder="Search accounts by account number...">
				<button type="submit" class="search-btn">Search</button>
				<div>
				<%Account acc1=(Account)request.getAttribute("acc");
				if(acc1!=null){%>
					<div class="alert alert-success text-center">
						<strong>Account Number:</strong> <%=acc1.getAccnum() %> || <strong>Account Holder:</strong>
						<%=acc1.getAccname() %> || <strong>Email:</strong> <%=acc1.getEmail() %> || <strong>Phone:</strong>
						<%=acc1.getPhone() %> || <strong>Balance:</strong> <%=acc1.getInitialbalance() %>  || <strong>Password:</strong><%=acc1.getPass() %>
					</div>

				<%}
				String error=(String)request.getAttribute("error");
				if(error!=null){ %>
					<div class="alert alert-danger text-center">
						<p><%=error %></p>
					</div>
			<%} %>
			</div>
			</form>
			
			<!-- Table -->
			<div class="table-container">
				<table class="table">
					<thead>
						<tr>
							<th>Account Number</th>
							<th>Customer Name</th>
							<th>Email</th>
							<th>Phone</th>
							<th>Balance</th>
							<th>Password</th>

						</tr>
					</thead>
					<%
                String accno=(String)session.getAttribute("account");
                List<Account> accc=DbInteraction.allAccountDetails();
                for(Account acc:accc)
                {
                %>
					<tbody>
						<tr>
							<td><%= acc.getAccnum() %></td>
							<td><%= acc.getAccname() %></td>
							<td><%= acc.getEmail() %></td>
							<td><%= acc.getPhone() %></td>
							<td><%= acc.getInitialbalance() %></td>
							<td><%= acc.getPass() %></td>
						</tr>

					</tbody>
					<%} %>

				</table>
			</div>
		</div>
	</div>
</body>
</html>
