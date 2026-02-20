package com.user.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.UserDAOImpl;
import com.DB.DBConnect;
import com.entity.User;

@WebServlet("/update_profile")
public class UpdateProfileServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int id=Integer.parseInt(req.getParameter("id"));
		String uname=req.getParameter("uname");
		String email=req.getParameter("email");
		String phno=req.getParameter("phno");
		String password=req.getParameter("pword");
		
		User us = new User();
		us.setId(id);
		us.setName(uname);
		us.setEmail(email);
		us.setPhno(phno);
		
		HttpSession session = req.getSession();
		UserDAOImpl dao = new UserDAOImpl(DBConnect.getConn());
		boolean f=dao.checkpwd(id, password);
		
		if(f) {
			boolean f2=dao.updateProfile(us);
			if(f2) {
				session.setAttribute("succMsg", "Profile Update Successfull..");
				resp.sendRedirect("edit_profile.jsp");
			}
			else {
				session.setAttribute("failedMsg", "Something Wrong on Server..");
				resp.sendRedirect("edit_profile.jsp");
			}
		}
		else {
			session.setAttribute("failedMsg", "Your Password is Incorrect..");
			resp.sendRedirect("edit_profile.jsp");
		}
		
		
	}

}
