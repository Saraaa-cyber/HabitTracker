package com.sara.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.mysql.cj.Session;

import jakarta.servlet.Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


/**
 * Servlet implementation class Login
 */
@WebServlet("/Login")
public class Login extends HttpServlet implements Servlet {
	private static final long serialVersionUID = 1L;
	private   String url="jdbc:mysql://localhost:3306/habit_tracker";
	private String admin="root";
	private final String admin_pass="root@123";

    /**
     * Default constructor. 
     */
    public Login() {
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			String uname=request.getParameter("uname");
			String pass=request.getParameter("pass");
					
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection(url,admin,admin_pass);
			String s1="select * from users where uname=? and pass=?";
			PreparedStatement p1=con.prepareStatement(s1);
			p1.setString(1,uname);
			p1.setString(2, pass);
			ResultSet rs=p1.executeQuery();
			HttpSession session=request.getSession();
			if(rs.next()) {
				session.setAttribute("uname", uname);
				response.sendRedirect("ViewHabits");
			}else {
				session.setAttribute("msg", "Invalid credentials");
				response.sendRedirect("login.jsp");
			}p1.close();
			con.close();
			rs.close();
			
			
			
		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("error.jsp");
		}	
		
	}

	
	

}
