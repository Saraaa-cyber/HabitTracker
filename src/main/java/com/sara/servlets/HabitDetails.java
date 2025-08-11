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
 * Servlet implementation class HabitDetails
 */
@WebServlet("/HabitDetails")
public class HabitDetails extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private final String url = "jdbc:mysql://localhost:3306/habit_tracker";
    private final String admin = "db_user";
    private final String admin_pass = "db_pass";
    /**
     * Default constructor. 
     */
    public HabitDetails() {
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
	    if (id == null || id.trim().isEmpty()) {
	        response.sendRedirect("ViewHabits");
	        return;
	    }

	    int hb_id = 0;
	    try {
	    	hb_id = Integer.parseInt(id);
	    } catch (NumberFormatException e) {
	        response.sendRedirect("view_habits.jsp");
	        return;
	    }

	    

	    Connection conn = null;
	    PreparedStatement ps = null;
	    ResultSet rs = null;
	    Map<String, String> habitDetails = new HashMap<>();

	    try {
	        Class.forName("com.mysql.cj.jdbc.Driver");
	        conn = DriverManager.getConnection(url, admin, admin_pass);

	        String sql = "SELECT * FROM habits WHERE id = ?";
	        ps = conn.prepareStatement(sql);
	        ps.setInt(1, hb_id);
	        rs = ps.executeQuery();

	        if (rs.next()) {
	        	habitDetails.put("id", String.valueOf(hb_id));
	            habitDetails.put("habit_name", rs.getString("habit_name"));
	            habitDetails.put("description", rs.getString("description"));
	            habitDetails.put("start_date", rs.getString("start_date"));
	            habitDetails.put("total_days", String.valueOf(rs.getInt("total_days")));
	            habitDetails.put("completed_days", String.valueOf(rs.getInt("completed_days")));
	            habitDetails.put("streak", String.valueOf(rs.getInt("streak")));
	            int total = rs.getInt("total_days");
	            int completed = rs.getInt("completed_days");
	            String percentage = (total > 0) ? String.format("%.2f%%", completed * 100.0 / total) : "N/A";
	            habitDetails.put("percentage", percentage);
	        } else {
	            response.sendRedirect("ViewHabits");
	            return;
	        }
	        
	        request.setAttribute("habitDetails", habitDetails);
	        RequestDispatcher rd=request.getRequestDispatcher("habit_details.jsp");
	        rd.forward(request, response);
	    } catch (Exception e) {
	    	e.printStackTrace();
			response.sendRedirect("error.jsp");
	    } finally {
	        try { if(rs != null) rs.close(); } catch(Exception e) {}
	        try { if(ps != null) ps.close(); } catch(Exception e) {}
	        try { if(conn != null) conn.close(); } catch(Exception e) {}
	    }
	}

	

}
