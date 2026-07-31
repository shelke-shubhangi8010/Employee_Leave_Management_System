package controller;

import java.io.IOException;


import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


import dao.EmployeeDAO;
import model.Employee;

public class EmployeeLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private EmployeeDAO employeeDAO;

    @Override
    public void init() throws ServletException {

        employeeDAO = new EmployeeDAO();
    }

    // =========================================================
    // POST : EMPLOYEE LOGIN
    // =========================================================

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Remove extra spaces
        if (email != null) {
            email = email.trim().toLowerCase();
        }

        if (password != null) {
            password = password.trim();
        }

        // =====================================================
        // EMPTY FIELD VALIDATION
        // =====================================================

        if (email == null || email.isEmpty()
                || password == null || password.isEmpty()) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee-login.jsp"
                + "?msg=Please enter email and password"
            );

            return;
        }

        try {

            // =================================================
            // LOGIN CHECK
            // =================================================

            Employee employee =
                employeeDAO.loginEmployee(email, password);

            // =================================================
            // SUCCESS
            // =================================================

            if (employee != null) {

                HttpSession session =
                    request.getSession();

                session.setAttribute(
                    "employee",
                    employee
                );

                // Optional: save employee id separately
                session.setAttribute(
                    "employeeId",
                    employee.getEmpId()
                );

                response.sendRedirect(
                    request.getContextPath()
                    + "/employee/employee-dashboard.jsp"
                );

            }

            // =================================================
            // INVALID LOGIN
            // =================================================

            else {

                response.sendRedirect(
                    request.getContextPath()
                    + "/employee-login.jsp"
                    + "?msg=Invalid email or password"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath()
                + "/employee-login.jsp"
                + "?msg=Something went wrong. Please try again."
            );
        }
    }

    // =========================================================
    // GET : OPEN EMPLOYEE LOGIN PAGE
    // =========================================================

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
            request.getContextPath()
            + "/employee-login.jsp"
        );
    }
}