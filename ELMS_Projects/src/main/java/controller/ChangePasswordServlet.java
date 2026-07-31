package controller;

import java.io.IOException;


import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.EmployeeDAO;
import model.Employee;

public class ChangePasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private EmployeeDAO employeeDAO;

    @Override
    public void init() throws ServletException {
        employeeDAO = new EmployeeDAO();
    }

    // =========================================================
    // POST : CHANGE PASSWORD
    // =========================================================

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // -----------------------------------------------------
        // Employee Session Check
        // -----------------------------------------------------

        HttpSession session =
            request.getSession(false);

        if (session == null
                || session.getAttribute("employee") == null) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee-login.jsp"
            );

            return;
        }

        Employee employee =
            (Employee) session.getAttribute("employee");


        // -----------------------------------------------------
        // Get Form Values
        // -----------------------------------------------------

        String currentPassword =
            request.getParameter("currentPassword");

        String newPassword =
            request.getParameter("newPassword");

        String confirmPassword =
            request.getParameter("confirmPassword");


        // -----------------------------------------------------
        // Empty Validation
        // -----------------------------------------------------

        if (currentPassword == null
                || newPassword == null
                || confirmPassword == null
                || currentPassword.trim().isEmpty()
                || newPassword.trim().isEmpty()
                || confirmPassword.trim().isEmpty()) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/change-password.jsp"
                + "?msg=Please fill all password fields"
            );

            return;
        }


        currentPassword =
            currentPassword.trim();

        newPassword =
            newPassword.trim();

        confirmPassword =
            confirmPassword.trim();


        // -----------------------------------------------------
        // New Password Length
        // -----------------------------------------------------

        if (newPassword.length() < 6) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/change-password.jsp"
                + "?msg=New password must contain at least 6 characters"
            );

            return;
        }


        // -----------------------------------------------------
        // Confirm Password
        // -----------------------------------------------------

        if (!newPassword.equals(confirmPassword)) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/change-password.jsp"
                + "?msg=New password and confirm password do not match"
            );

            return;
        }


        // -----------------------------------------------------
        // Prevent Same Password
        // -----------------------------------------------------

        if (currentPassword.equals(newPassword)) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/change-password.jsp"
                + "?msg=New password must be different from current password"
            );

            return;
        }


        // -----------------------------------------------------
        // Change Password
        // -----------------------------------------------------

        boolean result =
            employeeDAO.changePassword(
                employee.getEmpId(),
                currentPassword,
                newPassword
            );


        // -----------------------------------------------------
        // Success
        // -----------------------------------------------------

        if (result) {

            // Update session object
            employee.setPassword(newPassword);

            session.setAttribute(
                "employee",
                employee
            );

            response.sendRedirect(
                request.getContextPath()
                + "/employee/change-password.jsp"
                + "?success=Password changed successfully"
            );

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/change-password.jsp"
                + "?msg=Current password is incorrect"
            );
        }
    }


    // =========================================================
    // GET : CHANGE PASSWORD PAGE
    // =========================================================

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
            request.getSession(false);

        if (session == null
                || session.getAttribute("employee") == null) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee-login.jsp"
            );

            return;
        }

        response.sendRedirect(
            request.getContextPath()
            + "/employee/change-password.jsp"
        );
    }
}
