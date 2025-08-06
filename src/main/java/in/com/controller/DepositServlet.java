package in.com.controller;

import java.io.IOException;

import in.com.dao.DbInteraction;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/deposit")
public class DepositServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession hs= req.getSession() ;
		double amount =(double) hs.getAttribute("balance");
		double depamount =Double.parseDouble(req.getParameter("amount"));
		DbInteraction.deposit(depamount, amount,hs);
		
		System.out.println(amount);
		System.out.println(depamount);
		req.getRequestDispatcher("deposit.jsp").forward(req, resp);
		
	}
	
}
