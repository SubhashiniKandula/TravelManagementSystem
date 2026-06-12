package com.travel.servlet;

import com.travel.dao.UserDAO;
import com.travel.model.User;

import java.io.IOException;

import javax.servlet.*;
import javax.servlet.http.*;

public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        User user = new User();

        user.setFullName(fullName);
        user.setUsername(username);
        user.setEmail(email);
        user.setPassword(password);
        user.setPhone(phone);
        user.setAddress(address);

        UserDAO userDAO = new UserDAO();

        boolean status = userDAO.registerUser(user);

        if(status){

            response.sendRedirect("login.jsp");

        } else {

            request.setAttribute("message",
                    "Registration Failed!");

            RequestDispatcher rd =
                    request.getRequestDispatcher("register.jsp");

            rd.forward(request, response);
        }
    }
}