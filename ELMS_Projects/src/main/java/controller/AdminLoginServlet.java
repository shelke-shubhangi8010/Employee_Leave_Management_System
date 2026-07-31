package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.AdminDAO;
import model.Admin;

public class AdminLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // ============================
    // POST : Admin Login
    // ============================

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Get form values
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Remove extra spaces
        if (email != null) {
            email = email.trim();
        }

        if (password != null) {
            password = password.trim();
        }

        System.out.println("================================");
        System.out.println("Admin Login Request Received");
        System.out.println("Email : " + email);
        System.out.println("================================");

        try {

            // Validate empty fields
            if (email == null || email.isEmpty()
                    || password == null || password.isEmpty()) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin-login.jsp?msg=Please enter email and password"
                );

                return;
            }

            // Create DAO object
            AdminDAO adminDAO = new AdminDAO();

            // Check login
            Admin admin = adminDAO.loginAdmin(email, password);

            // ============================
            // Login Success
            // ============================

            if (admin != null) {

                HttpSession session = request.getSession();

                session.setAttribute("admin", admin);

                System.out.println("Admin Login Successful");

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/admin-dashboard.jsp"
                );

            }

            // ============================
            // Login Failed
            // ============================

            else {

                System.out.println("Invalid Admin Credentials");

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin-login.jsp?msg=Invalid Email or Password"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath()
                + "/admin-login.jsp?msg=Something went wrong"
            );
        }
    }

    // ============================
    // GET : Open Login Page
    // ============================

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
            request.getContextPath()
            + "/admin-login.jsp"
        );
    }
}