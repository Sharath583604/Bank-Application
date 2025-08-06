package in.com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;



import in.com.dao.DbInteraction;

/**
 * Servlet implementation class SearchServlet
 */
@WebServlet("/search")
public class SearchServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String accn =request.getParameter("searchTerm");
		
		if(accn!=null) {
		request.setAttribute("acc", DbInteraction.getAccountDetailsbyacc(accn));
		request.getRequestDispatcher("adminviewaccount.jsp").forward(request, response);
		}else {
			request.setAttribute("error", "Account not found with the "+accn);
			request.getRequestDispatcher("adminviewaccount.jsp").forward(request, response);

		}
		
	}

}
