package jp.co.aforce.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.naming.InitialContext;
import javax.sql.DataSource;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import jp.co.aforce.tool.Page;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {       
	
	//ログイン画面からPostで飛んでくる。
	public void doPost(
		HttpServletRequest request, HttpServletResponse response
	) throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		Page.header(out);
		
		String inputId = request.getParameter("id");
		String inputPass = request.getParameter("password");
		
		String lastName = "";
		boolean isSuccess = false;
		
		try {
			InitialContext ic = new InitialContext();
			DataSource ds = (DataSource)ic.lookup(
				"java:comp/env/jdbc/shoppingsite");
			Connection con = ds.getConnection();
			
			PreparedStatement st = con.prepareStatement(
				"SELECT * FROM users WHERE MEMBER_ID = ? AND PASSWORD = ?");
			
			st.setString(1,inputId);
			st.setString(2,inputPass);
			
			ResultSet rs = st.executeQuery();
			
			if(rs.next()) {
				isSuccess = true;
				lastName = rs.getString("LAST_NAME");
			}
			
			rs.close();
			st.close();
			con.close();
			
		} catch(Exception e) {
			e.printStackTrace(out);
		}
		
		if(isSuccess) {
			HttpSession session = request.getSession();
			session.setAttribute("lastName", lastName);
			response.sendRedirect("views/user-menu.jsp");
		} else {
			response.sendRedirect("views/login-error.jsp");
		}
		
		Page.footer(out);
	}

}
