package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.UserDAO;
import com.model.User;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
 

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		User obj = new User();
		obj.setUsername(request.getParameter("username"));
		obj.setEmail(request.getParameter("email"));
		obj.setPassword(request.getParameter("password"));
		obj.setAge(Integer.parseInt(request.getParameter("age")));
		obj.setGender(request.getParameter("gender"));
		obj.setMobile(request.getParameter("mobile"));
		obj.setHeight(request.getParameter("height"));
		obj.setWeight(request.getParameter("weight"));
		
		UserDAO dao = new UserDAO();
		RequestDispatcher dispatcher = request.getRequestDispatcher("register.jsp");
		try {
		boolean status = dao.saveUser(obj);
		if(status) {
			dao.commit();
			request.setAttribute("status","Registered Successfully...." );
			dispatcher.forward(request, response);
		}else {
			dao.rollback();
			request.setAttribute("status","Registration Failed..." );
			dispatcher.forward(request, response);

		}
		}
		catch(ClassNotFoundException e) {
			System.out.println(e);
		}
		catch(SQLException e) {
			System.out.println(e);
		}
	}

}
