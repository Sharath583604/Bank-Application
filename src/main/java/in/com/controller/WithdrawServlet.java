package in.com.controller;

import java.io.IOException;

import in.com.dao.DbInteraction;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/withdraw")
public class WithdrawServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession hs= req.getSession() ;
		double amount =(double) hs.getAttribute("balance");
		double withamount =Double.parseDouble(req.getParameter("amount"));
		DbInteraction.withdraw(withamount, amount,hs);
		
		System.out.println(amount);
		System.out.println(withamount);
		req.getRequestDispatcher("withdraw.jsp").forward(req, resp);
		
	}
	
}
