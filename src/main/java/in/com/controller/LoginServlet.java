package in.com.controller;

import java.io.IOException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import in.com.dao.ConnectionClass;
import in.com.dao.DbInteraction;
import in.com.dto.Account;
import jakarta.servlet.GenericServlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/log")
public class LoginServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email = req.getParameter("email");
		String pass = req.getParameter("pass");

		try {
			Account logi = DbInteraction.login(email, pass);
			// System.out.println(logi);
			
			if (logi != null) {
				HttpSession hs=req.getSession();
				hs.setAttribute("name",logi.getAccname().toUpperCase());
				hs.setAttribute("email", logi.getEmail());
				hs.setAttribute("account", logi.getAccnum());
				hs.setAttribute("phone", logi.getPhone());
				hs.setAttribute("balance", logi.getInitialbalance());
				req.getRequestDispatcher("output.jsp").forward(req, resp);
			} else {
				req.getRequestDispatcher("unsu.html").forward(req, resp);

			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
