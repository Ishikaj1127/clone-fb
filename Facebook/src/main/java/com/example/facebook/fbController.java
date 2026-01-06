package com.example.facebook;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/login")
public class fbController extends HttpServlet {
    @Override
    public void init() throws ServletException {
        super.init();
        try {
            DatabaseUtil.initDatabase();
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String pass = req.getParameter("pass");
        String fname = req.getParameter("fname");
        String lname = req.getParameter("lname");
        String dob = req.getParameter("birthday");
        String gender = req.getParameter("gender");
        String LoginUser = null;
        String userFname = null, userImage = null;

        try {
            if (fname != null) {
                DatabaseUtil.addUser(fname, lname, dob, gender, username, pass);
                req.setAttribute("fname", fname);
                req.setAttribute("lname", lname);
                req.setAttribute("dob", dob);
                req.setAttribute("gender", gender);
                req.setAttribute("username", username);
                req.setAttribute("pass", pass);
                req.getRequestDispatcher("home.jsp").forward(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        try {
            LoginUser = DatabaseUtil.userLogin(username, pass);
            req.setAttribute("username", username);
            req.setAttribute("pass", pass);
            userFname = DatabaseUtil.userDetails(username);
            req.setAttribute("firstName", userFname);
            userImage = DatabaseUtil.userImage(username);
            req.setAttribute("image", userImage);
            if (username.equals(LoginUser)) {
                req.getRequestDispatcher("home.jsp").forward(req, resp);
            } else {
                req.getRequestDispatcher("index.jsp").forward(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}