package com.sara.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


/**
 * Servlet implementation class ViewHabits
 */
@WebServlet("/ViewHabits")
public class ViewHabits extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private final String url = "jdbc:mysql://localhost:3306/habit_tracker";
    private final String admin = "db_user";
    private final String admin_pass = "db_pass";
    public ViewHabits() {
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException
	, IOException {
		HttpSession session=request.getSession(false);
		if(session==null || session.getAttribute("uname")==null) {
			response.sendRedirect("login.jsp");
			return;
		}
		String uname=(String)session.getAttribute("uname");
		List<Map<String, String>> hbList=new ArrayList<>();
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection(url, admin, admin_pass);
			String s1="select * from habits where uname=?";
			PreparedStatement p1=con.prepareStatement(s1);
			p1.setString(1, uname);
			ResultSet rs=p1.executeQuery();
			while(rs.next()) {
				Map<String, String> habit=new HashMap<String, String>();
				
				int total=rs.getInt("total_days");
				int done=rs.getInt("completed_days");
				int streak=rs.getInt("streak");
				habit.put("id", String.valueOf(rs.getInt("id")));
				habit.put("habit_name",rs.getString("habit_name"));
				habit.put("total_days", String.valueOf(total));
				habit.put("completed_days", String.valueOf(done));
				habit.put("streak", String.valueOf(streak));
				
				double p=(total==0)?0:((double)done/total)*100;
				habit.put("percentage", String.format("%.2f", p)+"%");
				hbList.add(habit);
				
			}
			rs.close();
			p1.close();
			con.close();
			
			
		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("error.jsp");
			return;
		} 
		
		request.setAttribute("habits", hbList);
		RequestDispatcher rd=request.getRequestDispatcher("view_habits.jsp");
		rd.forward(request, response);
		
	}

	

}
