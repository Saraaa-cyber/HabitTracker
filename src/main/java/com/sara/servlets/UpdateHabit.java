package com.sara.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


/**
 * Servlet implementation class UpdateHabit
 */
@WebServlet
("/UpdateHabit")
public class UpdateHabit extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private final String url = "jdbc:mysql://localhost:3306/habit_tracker";
    private final String admin = "db_user";
    private final String admin_pass = "db_pass";
    public UpdateHabit() {
        // TODO Auto-generated constructor stub
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session=request.getSession(false);
		String uname=(String)session.getAttribute("uname");
		if(uname==null) {
			response.sendRedirect("login.jsp");
			return;
		}
		int hb_id=Integer.parseInt(request.getParameter("habit_id"));
		String date=request.getParameter("status_date");
		String status=request.getParameter("status");
		
		Connection con = null;
		PreparedStatement p1 = null, p2 = null, p3 = null, p4 = null, p5 = null, p6 = null, p7 = null,p = null, p8 = null;
		ResultSet rs1 = null, rs2 = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con=DriverManager.getConnection(url, admin, admin_pass);
			String s1="select * from habit_status where habit_id=? and status_date=?";
			p1=con.prepareStatement(s1);
			p1.setInt(1, hb_id);
			p1.setDate(2,Date.valueOf(date));
			rs1=p1.executeQuery();
			if(rs1.next()) {
				session.setAttribute("msg",  "You already updated the status for this date.");
			}else {
				String s2="insert into habit_status(uname,habit_id,status_date,status) values(?,?,?,?)";
				p2=con.prepareStatement(s2);
				p2.setString(1,uname);
				p2.setInt(2, hb_id);
				p2.setDate(3,Date.valueOf(date));
				p2.setString(4, status);
				int r=p2.executeUpdate();
				if(r>0) {
					//total_days
					String s3="update habits set total_days=total_days+1 where id=?";
					p3=con.prepareStatement(s3);
					p3.setInt(1,hb_id);
					p3.executeUpdate();
					
					if(status.equals("Done")) {
						//completed_days
						String s4="update habits set completed_days=completed_days+1 where id=?";
						p4=con.prepareStatement(s4);
						p4.setInt(1,hb_id);
						p4.executeUpdate();
						
						//prev_status
						String s5="select status_date, status from habit_status where habit_id=? and status_date<? order by status_date desc limit 1";
						p5=con.prepareStatement(s5);
						p5.setInt(1,hb_id);
						p5.setDate(2,Date.valueOf(date));
						
						rs2=p5.executeQuery();
						
						if(rs2.next()) {
							LocalDate pdate=rs2.getDate("status_date").toLocalDate();
							String pstatus=rs2.getString("status");
							
							LocalDate cdate=Date.valueOf(date).toLocalDate();
							long diff=ChronoUnit.DAYS.between(pdate, cdate);
							if(diff==1 && pstatus.equalsIgnoreCase("Done")) {
								String s6="update habits set streak=streak+1 where id=?";
								p6=con.prepareStatement(s6);
								p6.setInt(1,hb_id);
								p6.executeUpdate();
							}else {
								String s7="update habits set streak=1 where id=?";
								p7=con.prepareStatement(s7);
								p7.setInt(1,hb_id);
								p7.executeUpdate();
							}
							
							
						}else {
							String s8="update habits set streak=0 where id=?";
							p8=con.prepareStatement(s8);
							p8.setInt(1,hb_id);
							p8.executeUpdate();
						}
					}else if(status.equals("Missed")) {
						//reset_streak
						String s="update habits set streak=0 where id=?";
						p=con.prepareStatement(s);
						p.setInt(1,hb_id);
						
						p.executeUpdate();
					}
				}
				session.setAttribute("msg", "progrress recorded.");
			}
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("msg", "Something went wrong!");
			response.sendRedirect("error.jsp");
		}finally {
			try {
				if (rs1 != null) rs1.close();
				if (rs2 != null) rs2.close();
				if (p1 != null) p1.close();
				if (p2 != null) p2.close();
				if (p3 != null) p3.close();
				if (p4 != null) p4.close();
				if (p5 != null) p5.close();
				if (p6 != null) p6.close();
				if (p7 != null) p7.close();
				if (p8 != null) p8.close();
				if (p != null) p.close();
				if (con != null) con.close();
			} catch (Exception ex) {
				ex.printStackTrace();
				
				response.sendRedirect("error.jsp");
				return;
			}
		}
		
		
		response.sendRedirect("ViewHabits");
	}

}
