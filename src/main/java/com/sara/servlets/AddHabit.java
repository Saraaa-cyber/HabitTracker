package com.sara.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class AddHabit
 */
@WebServlet("/AddHabit")
public class AddHabit extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private final String url = "jdbc:mysql://localhost:3306/habit_tracker";
    private final String admin = "db_user";
    private final String admin_pass = "db_pass";
    public AddHabit() {
        // TODO Auto-generated constructor stub
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session=request.getSession(false);
		String uname=(String)session.getAttribute("uname");
		if(session==null || uname==null) {
			response.sendRedirect("login.jsp");
			return;
		}
		String hbname=request.getParameter("habit_name");
		String desc=request.getParameter("description");
		String dated=request.getParameter("start_date");
		
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection(url, admin, admin_pass);
			PreparedStatement p=con.prepareStatement("select * from habits where uname=? and habit_name=?");
			p.setString(1, uname);
			p.setString(2,hbname);
			ResultSet rs=p.executeQuery();
			if(rs.next()) {
				session.setAttribute("msg", "Habit already exists.");
				
				
			}else {
				String s1="insert into habits (uname,habit_name,description,start_date) values(?,?,?,?)";
				PreparedStatement p1=con.prepareStatement(s1);
				p1.setString(1, uname);
				p1.setString(2,hbname);
				p1.setString(3, desc);
				p1.setString(4, dated);
				int r=p1.executeUpdate();
				if(r>0) {
					session.setAttribute("msg", "Habit added successfully");
				}else{
					session.setAttribute("msg", "Failed to add Habit");
				}
			}
			p.close();
			con.close();
			rs.close();
			response.sendRedirect("ViewHabits");
		} catch (Exception e) {	
			e.printStackTrace();
			response.sendRedirect("error.jsp");
			
		}
		
		
	}

}
