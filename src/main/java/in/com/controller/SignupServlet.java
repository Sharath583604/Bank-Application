package in.com.controller;

import java.io.IOException;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.time.LocalDateTime;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import in.com.dao.ConnectionClass;
import in.com.dao.DbInteraction;
import in.com.dto.*;

@WebServlet("/signed")
public class SignupServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Account acc = new Account();
		String name = req.getParameter("accountName");
		acc.setAccname(name);
		String email = req.getParameter("email");
		acc.setEmail(email);
		long phone = Long.parseLong(req.getParameter("phoneNumber"));
		acc.setPhone(phone);
		double balance = Double.parseDouble(req.getParameter("initialBalance"));
		acc.setInitialbalance(balance);
		String pass = req.getParameter("password");
		acc.setPass(pass);

		int count = 768;
		String num = String.valueOf(acc.getPhone());
		String firstpart = num.substring(2, 6);
		String Accnum = (count) + "00010" + (firstpart);
		acc.setAccnum(Accnum);

		Account ref = DbInteraction.createAccount(acc);
		
		

		if (ref != null) {
			resp.sendRedirect("login.html");;
		}

	}

}
