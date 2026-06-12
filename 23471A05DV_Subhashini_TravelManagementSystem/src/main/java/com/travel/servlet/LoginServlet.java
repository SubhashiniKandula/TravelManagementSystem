package com.travel.servlet;

import com.travel.dao.UserDAO;
import com.travel.model.User;

import java.io.IOException;

import javax.servlet.*;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username =
                request.getParameter("username");

        String password =
                request.getParameter("password");

        UserDAO userDAO = new UserDAO();

        User user =
                userDAO.loginUser(username, password);

        if(user != null){

            HttpSession session =
                    request.getSession();

            session.setAttribute("user", user);

            response.sendRedirect("dashboard.jsp");

        } else {

            request.setAttribute("message",
                    "Invalid Username or Password!");

            RequestDispatcher rd =
                    request.getRequestDispatcher("login.jsp");

            rd.forward(request, response);
        }
    }
}