package com.sara.servlets;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class DeleteHabit
 */
@WebServlet("/DeleteHabit")
public class DeleteHabit extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private final String url = "jdbc:mysql://localhost:3306/habit_tracker";
    private final String admin = "db_user";
    private final String admin_pass = "db_pass";
    public DeleteHabit() {
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String id=request.getParameter("id");
		if(id==null || id.trim().isEmpty()) {
			response.sendRedirect("ViewHabits");
			return;
		}
		int hb_id=0;
		try {
			hb_id=Integer.parseInt(id);
		} catch (NumberFormatException e) {
			response.sendRedirect("ViewHabits");
			return;
		}
		
		Connection con = null;
        PreparedStatement p1=null ,p2=null;
        HttpSession session=request.getSession(false);
        try {
        	Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url,admin,admin_pass);
            
            String s2="delete from habit_status where habit_id=?";
           
            p2=con.prepareStatement(s2);
            p2.setInt(1, hb_id);
            
        	
            
            p2.executeUpdate();
            
            String s1="delete from habits where id=?";
            p1=con.prepareStatement(s1);
            p1.setInt(1, hb_id);
            int r=p1.executeUpdate();
            if(r>0) {
            	
                session.setAttribute("msg","Habit deleted successfully." );
            }else {
            	session.setAttribute("msg","Habit not found" );
            }
		} catch (Exception e) {
			e.printStackTrace();
            
            response.sendRedirect("error.jsp");
            
            return;
		} finally {
            try {if (p1 != null)p1.close();} catch (SQLException e) {e.printStackTrace();}
            try {if (p2 != null)p2.close();} catch (SQLException e) {e.printStackTrace();} 
            try {if (con != null)con.close();} catch (SQLException e) {e.printStackTrace();}
        }
        response.sendRedirect("ViewHabits");   
	}

}
