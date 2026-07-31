package controller;

import java.io.IOException;


import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


import dao.EmployeeDAO;
import model.Employee;

public class EmployeeProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private EmployeeDAO employeeDAO;

    @Override
    public void init() throws ServletException {
        employeeDAO = new EmployeeDAO();
    }

    // =========================================================
    // POST : UPDATE PROFILE
    // =========================================================

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("employee") == null) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee-login.jsp"
            );

            return;
        }

        Employee sessionEmployee =
            (Employee) session.getAttribute("employee");

        String phone =
            request.getParameter("phone");

        if (phone == null || phone.trim().isEmpty()) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/profile.jsp"
                + "?msg=Phone number is required"
            );

            return;
        }

        phone = phone.trim();

        if (!phone.matches("[0-9]{10}")) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/profile.jsp"
                + "?msg=Phone number must contain exactly 10 digits"
            );

            return;
        }

        boolean result =
            employeeDAO.updatePhone(
                sessionEmployee.getEmpId(),
                phone
            );

        if (result) {

            // Update session object also
            sessionEmployee.setPhone(phone);

            session.setAttribute(
                "employee",
                sessionEmployee
            );

            response.sendRedirect(
                request.getContextPath()
                + "/employee/profile.jsp"
                + "?msg=Profile updated successfully"
            );

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/profile.jsp"
                + "?msg=Unable to update profile"
            );
        }
    }

    // =========================================================
    // GET : PROFILE PAGE
    // =========================================================

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
            request.getContextPath()
            + "/employee/profile.jsp"
        );
    }
}