package in.com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet implementation class AdminServlet
 */
@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String adminid=request.getParameter("adminUsername");
		String password=request.getParameter("adminPassword");
		
		if(adminid.equalsIgnoreCase("sharath") && password.equalsIgnoreCase("admin")) {
			request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
		}
		else {
			request.getRequestDispatcher("index.html").forward(request, response);
		}
	}

}
