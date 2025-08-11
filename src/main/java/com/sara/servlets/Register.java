package com.sara.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.Servlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;


/**
 * Servlet implementation class Login
 */
@WebServlet("/Register")
public class Register extends HttpServlet implements Servlet {
	private static final long serialVersionUID = 1L;
	private final String url="jdbc:mysql://localhost:3306/habit_tracker";
	private final String admin="db_user";
	private final String admin_pass="db_pass";
    public Register() {
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String uname=request.getParameter("uname");
		
		try {
			
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection(url,admin,admin_pass);
			
			String s1="select * from users where uname=?";
			PreparedStatement p1=con.prepareStatement(s1);
			p1.setString(1,uname );
			ResultSet rs=p1.executeQuery();
			HttpSession session=request.getSession();
			if(rs.next()) {
				session.setAttribute("msg", "Username already exists");
				response.sendRedirect("register.jsp");
			}else {
				String email=request.getParameter("email");
				String contact=request.getParameter("contact");
				String pass=request.getParameter("pass");
				
				String s2="insert into users (uname,email,contact,pass) values (?,?,?,?)";
				PreparedStatement p2=con.prepareStatement(s2);
				p2.setString(1, uname);
				p2.setString(2,email);
				p2.setString(3, contact);
				p2.setString(4, pass);
				int i=p2.executeUpdate();
				if(i>0) {
					session.setAttribute("msg", "Registration successful");
					response.sendRedirect("login.jsp");
				}else {
					session.setAttribute("msg", "Registration failed.Try Again.");
					response.sendRedirect("register.jsp");
				}
				if(p1!=null)p1.close();
				if(p2!=null)p2.close();
				if(con!=null)con.close();
				if(rs!=null)rs.close();
				
			}
		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("error.jsp");
		}	
		
	}

	
	

}
