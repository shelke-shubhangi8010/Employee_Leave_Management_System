package controller;

import java.io.IOException;


import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


import dao.EmployeeDAO;
import model.Employee;

public class EmployeeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private EmployeeDAO employeeDAO;

    @Override
    public void init() throws ServletException {
        employeeDAO = new EmployeeDAO();
    }

    // =========================================================
    // POST
    // ADD / UPDATE EMPLOYEE
    // =========================================================

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Admin session check
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {

            response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp"
            );

            return;
        }

        String action = request.getParameter("action");

        if (action == null || action.trim().isEmpty()) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/employee-list.jsp?msg=Invalid action"
            );

            return;
        }

        // =====================================================
        // ADD EMPLOYEE
        // =====================================================

        if ("add".equalsIgnoreCase(action)) {

            addEmployee(request, response);

        }

        // =====================================================
        // UPDATE EMPLOYEE
        // =====================================================

        else if ("update".equalsIgnoreCase(action)) {

            updateEmployee(request, response);

        }

        else {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/employee-list.jsp?msg=Invalid action"
            );
        }
    }

    // =========================================================
    // GET
    // DELETE EMPLOYEE
    // =========================================================

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Admin session check
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {

            response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp"
            );

            return;
        }

        String action = request.getParameter("action");

        // =====================================================
        // DELETE
        // =====================================================

        if ("delete".equalsIgnoreCase(action)) {

            String id = request.getParameter("id");

            if (id == null || id.trim().isEmpty()) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/employee-list.jsp?msg=Invalid employee ID"
                );

                return;
            }

            try {

                int empId = Integer.parseInt(id);

                boolean result =
                    employeeDAO.deleteEmployee(empId);

                if (result) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/admin/employee-list.jsp"
                        + "?msg=Employee deleted successfully"
                    );

                } else {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/admin/employee-list.jsp"
                        + "?msg=Employee could not be deleted"
                    );
                }

            } catch (NumberFormatException e) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/employee-list.jsp"
                    + "?msg=Invalid employee ID"
                );
            }

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/employee-list.jsp"
            );
        }
    }

    // =========================================================
    // ADD EMPLOYEE METHOD
    // =========================================================

    private void addEmployee(HttpServletRequest request,
                             HttpServletResponse response)
            throws IOException {

        String employeeCode =
            request.getParameter("employeeCode");

        String name =
            request.getParameter("name");

        String email =
            request.getParameter("email");

        String password =
            request.getParameter("password");

        String departmentIdValue =
            request.getParameter("departmentId");

        String designation =
            request.getParameter("designation");

        String phone =
            request.getParameter("phone");

        String joiningDate =
            request.getParameter("joiningDate");


        // =====================================================
        // NULL / EMPTY VALIDATION
        // =====================================================

        if (employeeCode == null || employeeCode.trim().isEmpty()
                || name == null || name.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()
                || departmentIdValue == null
                || departmentIdValue.trim().isEmpty()
                || designation == null || designation.trim().isEmpty()
                || phone == null || phone.trim().isEmpty()
                || joiningDate == null
                || joiningDate.trim().isEmpty()) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Please fill all required fields"
            );

            return;
        }


        // Trim values

        employeeCode = employeeCode.trim().toUpperCase();
        name = name.trim();
        email = email.trim().toLowerCase();
        password = password.trim();
        designation = designation.trim();
        phone = phone.trim();
        joiningDate = joiningDate.trim();


        // =====================================================
        // EMPLOYEE CODE VALIDATION
        // =====================================================

        if (employeeCode.length() < 3) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Employee code must contain at least 3 characters"
            );

            return;
        }


        // =====================================================
        // NAME VALIDATION
        // =====================================================

        if (name.length() < 3) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Employee name is too short"
            );

            return;
        }

        if (!name.matches("[a-zA-Z .]+")) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Employee name contains invalid characters"
            );

            return;
        }


        // =====================================================
        // EMAIL VALIDATION
        // =====================================================

        if (!email.matches(
                "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Please enter a valid email address"
            );

            return;
        }


        // =====================================================
        // PASSWORD VALIDATION
        // =====================================================

        if (password.length() < 6) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Password must contain at least 6 characters"
            );

            return;
        }


        // =====================================================
        // DEPARTMENT ID
        // =====================================================

        int departmentId;

        try {

            departmentId =
                Integer.parseInt(departmentIdValue);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Please select a valid department"
            );

            return;
        }


        if (departmentId <= 0) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Please select a department"
            );

            return;
        }


        // =====================================================
        // PHONE VALIDATION
        // =====================================================

        if (!phone.matches("[0-9]{10}")) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Phone number must contain exactly 10 digits"
            );

            return;
        }


        // =====================================================
        // CHECK DUPLICATE EMPLOYEE CODE
        // =====================================================

        if (employeeDAO.isEmployeeCodeExists(employeeCode)) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Employee code already exists"
            );

            return;
        }


        // =====================================================
        // CHECK DUPLICATE EMAIL
        // =====================================================

        if (employeeDAO.isEmailExists(email)) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Email already exists"
            );

            return;
        }


        // =====================================================
        // CREATE EMPLOYEE OBJECT
        // =====================================================

        Employee employee = new Employee();

        employee.setEmployeeCode(employeeCode);
        employee.setName(name);
        employee.setEmail(email);
        employee.setPassword(password);
        employee.setDepartmentId(departmentId);
        employee.setDesignation(designation);
        employee.setPhone(phone);
        employee.setJoiningDate(joiningDate);


        // =====================================================
        // SAVE EMPLOYEE
        // =====================================================

        boolean result =
            employeeDAO.addEmployee(employee);


        if (result) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/employee-list.jsp"
                + "?msg=Employee added successfully"
            );

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/add-employee.jsp"
                + "?msg=Unable to add employee"
            );
        }
    }

    // =========================================================
    // UPDATE EMPLOYEE METHOD
    // =========================================================

    private void updateEmployee(HttpServletRequest request,
                                HttpServletResponse response)
            throws IOException {

        String empIdValue =
            request.getParameter("empId");

        String employeeCode =
            request.getParameter("employeeCode");

        String name =
            request.getParameter("name");

        String email =
            request.getParameter("email");

        String departmentIdValue =
            request.getParameter("departmentId");

        String designation =
            request.getParameter("designation");

        String phone =
            request.getParameter("phone");

        String joiningDate =
            request.getParameter("joiningDate");


        // =====================================================
        // REQUIRED VALIDATION
        // =====================================================

        if (empIdValue == null
                || employeeCode == null
                || name == null
                || email == null
                || departmentIdValue == null
                || designation == null
                || phone == null
                || joiningDate == null
                || empIdValue.trim().isEmpty()
                || employeeCode.trim().isEmpty()
                || name.trim().isEmpty()
                || email.trim().isEmpty()
                || departmentIdValue.trim().isEmpty()
                || designation.trim().isEmpty()
                || phone.trim().isEmpty()
                || joiningDate.trim().isEmpty()) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/employee-list.jsp"
                + "?msg=Required employee data is missing"
            );

            return;
        }


        int empId;
        int departmentId;


        try {

            empId =
                Integer.parseInt(empIdValue);

            departmentId =
                Integer.parseInt(departmentIdValue);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/employee-list.jsp"
                + "?msg=Invalid employee data"
            );

            return;
        }


        employeeCode = employeeCode.trim().toUpperCase();
        name = name.trim();
        email = email.trim().toLowerCase();
        designation = designation.trim();
        phone = phone.trim();
        joiningDate = joiningDate.trim();


        // =====================================================
        // BASIC VALIDATION
        // =====================================================

        if (employeeCode.length() < 3) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/edit-employee.jsp?id="
                + empId
                + "&msg=Invalid employee code"
            );

            return;
        }


        if (name.length() < 3
                || !name.matches("[a-zA-Z .]+")) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/edit-employee.jsp?id="
                + empId
                + "&msg=Invalid employee name"
            );

            return;
        }


        if (!email.matches(
                "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/edit-employee.jsp?id="
                + empId
                + "&msg=Invalid email address"
            );

            return;
        }


        if (departmentId <= 0) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/edit-employee.jsp?id="
                + empId
                + "&msg=Please select department"
            );

            return;
        }


        if (!phone.matches("[0-9]{10}")) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/edit-employee.jsp?id="
                + empId
                + "&msg=Phone number must contain 10 digits"
            );

            return;
        }


        // =====================================================
        // DUPLICATE CHECK
        // =====================================================

        Employee existing =
            employeeDAO.getEmployeeById(empId);

        if (existing == null) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/employee-list.jsp"
                + "?msg=Employee not found"
            );

            return;
        }


        Employee codeEmployee =
            employeeDAO.getEmployeeByCode(employeeCode);

        if (codeEmployee != null
                && codeEmployee.getEmpId() != empId) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/edit-employee.jsp?id="
                + empId
                + "&msg=Employee code already exists"
            );

            return;
        }


        // =====================================================
        // CREATE UPDATED EMPLOYEE
        // =====================================================

        Employee employee = new Employee();

        employee.setEmpId(empId);
        employee.setEmployeeCode(employeeCode);
        employee.setName(name);
        employee.setEmail(email);
        employee.setDepartmentId(departmentId);
        employee.setDesignation(designation);
        employee.setPhone(phone);
        employee.setJoiningDate(joiningDate);


        // =====================================================
        // UPDATE
        // =====================================================

        boolean result =
            employeeDAO.updateEmployee(employee);


        if (result) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/employee-list.jsp"
                + "?msg=Employee updated successfully"
            );

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/edit-employee.jsp?id="
                + empId
                + "&msg=Unable to update employee"
            );
        }
    }
}