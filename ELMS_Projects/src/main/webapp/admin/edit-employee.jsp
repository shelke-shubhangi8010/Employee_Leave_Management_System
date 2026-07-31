<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="dao.EmployeeDAO" %>
<%@ page import="dao.DepartmentDao" %>
<%@ page import="model.Employee" %>
<%@ page import="model.Department" %>
<%@ page import="model.Admin" %>

<%
    // =========================================================
    // ADMIN SESSION CHECK
    // =========================================================

    Admin admin = (Admin) session.getAttribute("admin");

    if (admin == null) {

        response.sendRedirect(
            request.getContextPath() + "/admin-login.jsp"
        );

        return;
    }

    // =========================================================
    // GET EMPLOYEE ID
    // =========================================================

    String id = request.getParameter("id");

    if (id == null || id.trim().isEmpty()) {

        response.sendRedirect(
            request.getContextPath()
            + "/admin/employee-list.jsp"
            + "?msg=Invalid employee ID"
        );

        return;
    }

    Employee employee = null;

    try {

        int empId = Integer.parseInt(id);

        EmployeeDAO employeeDAO = new EmployeeDAO();

        employee = employeeDAO.getEmployeeById(empId);

    } catch (NumberFormatException e) {

        response.sendRedirect(
            request.getContextPath()
            + "/admin/employee-list.jsp"
            + "?msg=Invalid employee ID"
        );

        return;
    }

    // =========================================================
    // EMPLOYEE NOT FOUND
    // =========================================================

    if (employee == null) {

        response.sendRedirect(
            request.getContextPath()
            + "/admin/employee-list.jsp"
            + "?msg=Employee not found"
        );

        return;
    }

    // =========================================================
    // GET DEPARTMENTS
    // =========================================================

    DepartmentDao departmentDAO = new DepartmentDao();

    ArrayList<Department> departments =
        departmentDAO.getAllDepartments();

    String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Edit Employee | ELMS</title>

<style>

/* =========================================================
   GLOBAL
========================================================= */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", Arial, sans-serif;
}

body {
    background: #f5f7fb;
    color: #1e293b;
}

/* =========================================================
   SIDEBAR
========================================================= */

.sidebar {

    position: fixed;

    left: 0;
    top: 0;

    width: 250px;
    height: 100vh;

    background: #111827;

    color: white;

    overflow-y: auto;

    z-index: 1000;
}

.logo-section {

    height: 75px;

    display: flex;

    align-items: center;

    padding: 0 22px;

    border-bottom:
        1px solid rgba(255,255,255,0.08);
}

.logo {

    width: 42px;
    height: 42px;

    border-radius: 12px;

    background: #2563eb;

    display: flex;

    justify-content: center;

    align-items: center;

    font-size: 20px;

    font-weight: 700;

    margin-right: 12px;
}

.logo-text {

    font-size: 18px;

    font-weight: 700;
}

.logo-subtitle {

    font-size: 10px;

    color: #94a3b8;

    margin-top: 2px;
}

.nav-title {

    color: #64748b;

    font-size: 11px;

    text-transform: uppercase;

    padding: 25px 20px 10px;

    letter-spacing: 1px;
}

.nav-link {

    display: flex;

    align-items: center;

    gap: 13px;

    color: #cbd5e1;

    text-decoration: none;

    margin: 5px 12px;

    padding: 13px 15px;

    border-radius: 10px;

    font-size: 14px;

    transition: 0.3s;
}

.nav-link:hover,
.nav-link.active {

    background: #2563eb;

    color: white;
}

.nav-icon {

    width: 20px;

    text-align: center;
}

.logout-link {

    margin-top: 20px;

    color: #fca5a5;
}

.logout-link:hover {

    background: #dc2626;

    color: white;
}

/* =========================================================
   MAIN
========================================================= */

.main {

    margin-left: 250px;

    min-height: 100vh;
}

/* =========================================================
   TOPBAR
========================================================= */

.topbar {

    height: 75px;

    background: white;

    display: flex;

    justify-content: space-between;

    align-items: center;

    padding: 0 30px;

    border-bottom: 1px solid #e5e7eb;

    position: sticky;

    top: 0;

    z-index: 100;
}

.page-heading h2 {

    font-size: 22px;

    color: #111827;
}

.page-heading p {

    font-size: 12px;

    color: #64748b;

    margin-top: 3px;
}

.admin-info {

    display: flex;

    align-items: center;

    gap: 12px;
}

.admin-details {

    text-align: right;
}

.admin-name {

    font-size: 14px;

    font-weight: 600;
}

.admin-role {

    font-size: 11px;

    color: #64748b;
}

.admin-avatar {

    width: 42px;
    height: 42px;

    border-radius: 50%;

    background: #dbeafe;

    color: #1d4ed8;

    display: flex;

    align-items: center;

    justify-content: center;

    font-weight: 700;
}

/* =========================================================
   CONTENT
========================================================= */

.content {

    padding: 30px;
}

/* =========================================================
   BREADCRUMB
========================================================= */

.breadcrumb {

    display: flex;

    align-items: center;

    gap: 8px;

    font-size: 12px;

    color: #64748b;

    margin-bottom: 22px;
}

.breadcrumb a {

    color: #2563eb;

    text-decoration: none;
}

.breadcrumb a:hover {

    text-decoration: underline;
}

/* =========================================================
   ALERT
========================================================= */

.alert {

    max-width: 1000px;

    margin: 0 auto 20px;

    padding: 13px 16px;

    border-radius: 10px;

    font-size: 13px;

    font-weight: 500;
}

.alert-error {

    color: #991b1b;

    background: #fee2e2;

    border: 1px solid #fecaca;
}

.alert-success {

    color: #166534;

    background: #dcfce7;

    border: 1px solid #bbf7d0;
}

/* =========================================================
   FORM CARD
========================================================= */

.form-card {

    max-width: 1000px;

    margin: 0 auto;

    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 18px;

    overflow: hidden;

    box-shadow:
        0 10px 30px rgba(15,23,42,0.05);
}

.form-header {

    padding: 24px 28px;

    display: flex;

    align-items: center;

    gap: 15px;

    border-bottom: 1px solid #eef2f7;
}

.header-icon {

    width: 52px;
    height: 52px;

    border-radius: 14px;

    background: #eff6ff;

    color: #2563eb;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 24px;

    font-weight: 700;
}

.header-text h3 {

    font-size: 19px;

    color: #111827;

    margin-bottom: 4px;
}

.header-text p {

    font-size: 12px;

    color: #64748b;
}

/* =========================================================
   FORM BODY
========================================================= */

.form-body {

    padding: 30px;
}

.form-row {

    display: grid;

    grid-template-columns: 1fr 1fr;

    gap: 20px;
}

.form-group {

    margin-bottom: 22px;
}

.form-label {

    display: block;

    margin-bottom: 8px;

    font-size: 13px;

    font-weight: 600;

    color: #374151;
}

.required {

    color: #dc2626;
}

.form-control {

    width: 100%;

    height: 50px;

    border: 1px solid #dbe2ea;

    border-radius: 10px;

    padding: 0 15px;

    background: #f8fafc;

    color: #1e293b;

    font-size: 14px;

    outline: none;

    transition: 0.3s;
}

.form-control:focus {

    border-color: #2563eb;

    background: white;

    box-shadow:
        0 0 0 4px rgba(37,99,235,0.10);
}

select.form-control {

    cursor: pointer;
}

.help-text {

    margin-top: 7px;

    font-size: 11px;

    color: #94a3b8;
}

/* =========================================================
   READ ONLY FIELDS
========================================================= */

.readonly {

    background: #f1f5f9;

    color: #64748b;

    cursor: not-allowed;
}

/* =========================================================
   EMPLOYEE ID
========================================================= */

.id-box {

    min-height: 50px;

    display: flex;

    justify-content: space-between;

    align-items: center;

    padding: 0 15px;

    border-radius: 10px;

    background: #f8fafc;

    border: 1px solid #e5e7eb;
}

.id-label {

    font-size: 12px;

    color: #64748b;
}

.id-value {

    font-size: 13px;

    font-weight: 700;

    color: #1d4ed8;
}

/* =========================================================
   PASSWORD NOTE
========================================================= */

.password-note {

    margin-top: 12px;

    padding: 12px 14px;

    border-radius: 9px;

    background: #fffbeb;

    border: 1px solid #fde68a;

    color: #92400e;

    font-size: 11px;

    line-height: 1.6;
}

/* =========================================================
   ACTION BUTTONS
========================================================= */

.form-actions {

    display: flex;

    justify-content: flex-end;

    gap: 12px;

    margin-top: 10px;

    padding-top: 24px;

    border-top: 1px solid #eef2f7;
}

.btn {

    min-width: 135px;

    height: 46px;

    border-radius: 9px;

    border: none;

    padding: 0 20px;

    font-size: 13px;

    font-weight: 600;

    cursor: pointer;

    text-decoration: none;

    display: inline-flex;

    align-items: center;

    justify-content: center;

    transition: 0.3s;
}

.btn-cancel {

    color: #475569;

    background: #f1f5f9;
}

.btn-cancel:hover {

    background: #e2e8f0;
}

.btn-primary {

    color: white;

    background:
        linear-gradient(
            135deg,
            #2563eb,
            #1d4ed8
        );
}

.btn-primary:hover {

    transform: translateY(-1px);

    box-shadow:
        0 8px 20px rgba(37,99,235,0.25);
}

/* =========================================================
   RESPONSIVE
========================================================= */

@media (max-width: 900px) {

    .form-row {

        grid-template-columns: 1fr;
    }
}

@media (max-width: 768px) {

    .sidebar {

        width: 210px;
    }

    .main {

        margin-left: 210px;
    }

    .content {

        padding: 20px;
    }

    .admin-details {

        display: none;
    }
}

@media (max-width: 600px) {

    .sidebar {

        position: relative;

        width: 100%;

        height: auto;
    }

    .main {

        margin-left: 0;
    }

    .topbar {

        position: relative;

        padding: 0 18px;
    }

    .content {

        padding: 15px;
    }

    .form-header,
    .form-body {

        padding: 20px;
    }

    .form-actions {

        flex-direction: column;
    }

    .btn {

        width: 100%;
    }
}

</style>

</head>

<body>

<!-- =========================================================
     SIDEBAR
========================================================= -->

<div class="sidebar">

    <div class="logo-section">

        <div class="logo">
            A
        </div>

        <div>

            <div class="logo-text">
                ELMS
            </div>

            <div class="logo-subtitle">
                Leave Management System
            </div>

        </div>

    </div>


    <div class="nav-title">
        Main Menu
    </div>


    <a href="admin-dashboard.jsp"
       class="nav-link">

        <span class="nav-icon">⌂</span>

        Dashboard

    </a>


    <a href="department-list.jsp"
       class="nav-link">

        <span class="nav-icon">▦</span>

        Departments

    </a>


    <a href="employee-list.jsp"
       class="nav-link active">

        <span class="nav-icon">♙</span>

        Employees

    </a>


    <a href="leave-requests.jsp"
       class="nav-link">

        <span class="nav-icon">▤</span>

        Leave Requests

    </a>


    <div class="nav-title">
        Management
    </div>


    <a href="reports.jsp"
       class="nav-link">

        <span class="nav-icon">◫</span>

        Leave Reports

    </a>


    <a href="profile.jsp"
       class="nav-link">

        <span class="nav-icon">◯</span>

        My Profile

    </a>


    <a href="<%= request.getContextPath() %>/LogoutServlet?role=admin"
       class="nav-link logout-link">

        <span class="nav-icon">⇥</span>

        Logout

    </a>

</div>


<!-- =========================================================
     MAIN
========================================================= -->

<div class="main">


    <!-- TOPBAR -->

    <div class="topbar">

        <div class="page-heading">

            <h2>Edit Employee</h2>

            <p>
                Update employee information
            </p>

        </div>


        <div class="admin-info">

            <div class="admin-details">

                <div class="admin-name">
                    <%= admin.getName() %>
                </div>

                <div class="admin-role">
                    System Administrator
                </div>

            </div>


            <div class="admin-avatar">

                <%
                    String adminName = admin.getName();

                    if (adminName != null
                            && !adminName.trim().isEmpty()) {

                        out.print(
                            adminName
                            .substring(0, 1)
                            .toUpperCase()
                        );

                    } else {

                        out.print("A");
                    }
                %>

            </div>

        </div>

    </div>


    <!-- =====================================================
         CONTENT
    ====================================================== -->

    <div class="content">


        <!-- BREADCRUMB -->

        <div class="breadcrumb">

            <a href="admin-dashboard.jsp">
                Dashboard
            </a>

            <span>›</span>

            <a href="employee-list.jsp">
                Employees
            </a>

            <span>›</span>

            <span>Edit Employee</span>

        </div>


        <!-- MESSAGE -->

        <%
            if (msg != null
                    && !msg.trim().isEmpty()) {

                String lowerMsg =
                    msg.toLowerCase();

                boolean success =
                    lowerMsg.contains("successfully")
                    || lowerMsg.contains("updated");

                if (success) {
        %>

            <div class="alert alert-success">
                ✓ <%= msg %>
            </div>

        <%
                } else {
        %>

            <div class="alert alert-error">
                ⚠ <%= msg %>
            </div>

        <%
                }
            }
        %>


        <!-- =================================================
             FORM CARD
        ================================================== -->

        <div class="form-card">


            <!-- HEADER -->

            <div class="form-header">

                <div class="header-icon">
                    ✎
                </div>

                <div class="header-text">

                    <h3>
                        Update Employee Information
                    </h3>

                    <p>
                        Modify the employee details below.
                    </p>

                </div>

            </div>


            <!-- FORM BODY -->

            <div class="form-body">


                <form
                    action="<%= request.getContextPath() %>/EmployeeServlet"
                    method="post"
                    onsubmit="return validateEmployeeForm()">


                    <input type="hidden"
                           name="action"
                           value="update">


                    <input type="hidden"
                           name="empId"
                           value="<%= employee.getEmpId() %>">


                    <!-- =================================================
                         ROW 1
                    ================================================== -->

                    <div class="form-row">


                        <!-- Employee ID -->

                        <div class="form-group">

                            <label class="form-label">
                                Employee ID
                            </label>

                            <div class="id-box">

                                <span class="id-label">
                                    System ID
                                </span>

                                <span class="id-value">
                                    #<%= employee.getEmpId() %>
                                </span>

                            </div>

                        </div>


                        <!-- Employee Code -->

                        <div class="form-group">

                            <label class="form-label">

                                Employee Code

                                <span class="required">
                                    *
                                </span>

                            </label>

                            <input
                                type="text"
                                name="employeeCode"
                                id="employeeCode"
                                class="form-control"
                                value="<%= employee.getEmployeeCode() %>"
                                maxlength="20"
                                required>

                            <div class="help-text">
                                Employee code must be unique.
                            </div>

                        </div>

                    </div>


                    <!-- =================================================
                         ROW 2
                    ================================================== -->

                    <div class="form-row">


                        <!-- Name -->

                        <div class="form-group">

                            <label class="form-label">

                                Full Name

                                <span class="required">
                                    *
                                </span>

                            </label>

                            <input
                                type="text"
                                name="name"
                                id="name"
                                class="form-control"
                                value="<%= employee.getName() %>"
                                maxlength="100"
                                required>

                        </div>


                        <!-- Email -->

                        <div class="form-group">

                            <label class="form-label">

                                Email Address

                                <span class="required">
                                    *
                                </span>

                            </label>

                            <input
                                type="email"
                                name="email"
                                id="email"
                                class="form-control"
                                value="<%= employee.getEmail() %>"
                                maxlength="100"
                                required>

                        </div>

                    </div>


                    <!-- =================================================
                         ROW 3
                    ================================================== -->

                    <div class="form-row">


                        <!-- Department -->

                        <div class="form-group">

                            <label class="form-label">

                                Department

                                <span class="required">
                                    *
                                </span>

                            </label>


                            <select
                                name="departmentId"
                                id="departmentId"
                                class="form-control"
                                required>


                                <option value="">
                                    Select Department
                                </option>


                                <%
                                    if (departments != null
                                            && !departments.isEmpty()) {

                                        for (Department dept : departments) {

                                            boolean selected =
                                                dept.getDeptId()
                                                == employee.getDepartmentId();
                                %>

                                    <option
                                        value="<%= dept.getDeptId() %>"
                                        <%= selected ? "selected" : "" %>>

                                        <%= dept.getDeptName() %>

                                    </option>

                                <%
                                        }

                                    } else {
                                %>

                                    <option value="">
                                        No Departments Available
                                    </option>

                                <%
                                    }
                                %>

                            </select>

                        </div>


                        <!-- Designation -->

                        <div class="form-group">

                            <label class="form-label">

                                Designation

                                <span class="required">
                                    *
                                </span>

                            </label>

                            <input
                                type="text"
                                name="designation"
                                id="designation"
                                class="form-control"
                                value="<%= employee.getDesignation() %>"
                                maxlength="100"
                                required>

                        </div>

                    </div>


                    <!-- =================================================
                         ROW 4
                    ================================================== -->

                    <div class="form-row">


                        <!-- Phone -->

                        <div class="form-group">

                            <label class="form-label">

                                Phone Number

                                <span class="required">
                                    *
                                </span>

                            </label>

                            <input
                                type="tel"
                                name="phone"
                                id="phone"
                                class="form-control"
                                value="<%= employee.getPhone() %>"
                                maxlength="10"
                                inputmode="numeric"
                                required>

                        </div>


                        <!-- Joining Date -->

                        <div class="form-group">

                            <label class="form-label">

                                Joining Date

                                <span class="required">
                                    *
                                </span>

                            </label>

                            <input
                                type="date"
                                name="joiningDate"
                                id="joiningDate"
                                class="form-control"
                                value="<%= employee.getJoiningDate() %>"
                                required>

                        </div>

                    </div>


                    <!-- PASSWORD NOTE -->

                    <div class="password-note">

                        <strong>Password:</strong>
                        Employee password is not changed from
                        this form. Use the Employee Change Password
                        module for password updates.

                    </div>


                    <!-- ACTIONS -->

                    <div class="form-actions">

                        <a
                            href="employee-list.jsp"
                            class="btn btn-cancel">

                            Cancel

                        </a>


                        <button
                            type="submit"
                            class="btn btn-primary">

                            Update Employee

                        </button>

                    </div>


                </form>

            </div>

        </div>


    </div>

</div>


<!-- =========================================================
     JAVASCRIPT
========================================================= -->

<script>

function validateEmployeeForm() {

    const employeeCode =
        document.getElementById(
            "employeeCode"
        ).value.trim();

    const name =
        document.getElementById(
            "name"
        ).value.trim();

    const email =
        document.getElementById(
            "email"
        ).value.trim();

    const department =
        document.getElementById(
            "departmentId"
        ).value;

    const designation =
        document.getElementById(
            "designation"
        ).value.trim();

    const phone =
        document.getElementById(
            "phone"
        ).value.trim();

    const joiningDate =
        document.getElementById(
            "joiningDate"
        ).value;


    // Employee code

    if (employeeCode.length < 3) {

        alert(
            "Employee code must contain at least 3 characters."
        );

        return false;
    }


    // Name

    if (name.length < 3) {

        alert(
            "Employee name must contain at least 3 characters."
        );

        return false;
    }


    if (!/^[a-zA-Z .]+$/.test(name)) {

        alert(
            "Employee name can contain only letters and spaces."
        );

        return false;
    }


    // Email

    const emailPattern =
        /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (!emailPattern.test(email)) {

        alert(
            "Please enter a valid email address."
        );

        return false;
    }


    // Department

    if (department === "") {

        alert(
            "Please select a department."
        );

        return false;
    }


    // Designation

    if (designation.length < 2) {

        alert(
            "Please enter a valid designation."
        );

        return false;
    }


    // Phone

    if (!/^[0-9]{10}$/.test(phone)) {

        alert(
            "Phone number must contain exactly 10 digits."
        );

        return false;
    }


    // Joining date

    if (joiningDate === "") {

        alert(
            "Please select joining date."
        );

        return false;
    }


    return true;
}

</script>

</body>

</html>