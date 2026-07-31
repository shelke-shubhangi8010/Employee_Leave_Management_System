<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="dao.DepartmentDao" %>
<%@ page import="model.Department" %>
<%@ page import="model.Admin" %>

<%
    // ============================
    // Admin Session Check
    // ============================

    Admin admin = (Admin) session.getAttribute("admin");

    if (admin == null) {

        response.sendRedirect(
            request.getContextPath() + "/admin-login.jsp"
        );

        return;
    }

    // ============================
    // Get Department ID
    // ============================

    String id = request.getParameter("id");

    if (id == null || id.trim().isEmpty()) {

        response.sendRedirect(
            request.getContextPath()
            + "/admin/department-list.jsp?msg=Invalid department ID"
        );

        return;
    }

    Department department = null;

    try {

        int deptId = Integer.parseInt(id);

        DepartmentDao departmentDAO = new DepartmentDao();

        department = departmentDAO.getDepartmentById(deptId);

    } catch (NumberFormatException e) {

        response.sendRedirect(
            request.getContextPath()
            + "/admin/department-list.jsp?msg=Invalid department ID"
        );

        return;
    }

    // ============================
    // Department Not Found
    // ============================

    if (department == null) {

        response.sendRedirect(
            request.getContextPath()
            + "/admin/department-list.jsp?msg=Department not found"
        );

        return;
    }

    String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Edit Department | ELMS</title>

<style>

/* ============================
   GLOBAL
============================ */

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

/* ============================
   SIDEBAR
============================ */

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

    border-bottom: 1px solid rgba(255,255,255,0.08);
}

.logo {
    width: 42px;
    height: 42px;

    border-radius: 12px;

    background: #2563eb;

    display: flex;
    justify-content: center;
    align-items: center;

    color: white;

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

/* ============================
   MAIN
============================ */

.main {
    margin-left: 250px;
    min-height: 100vh;
}

/* ============================
   TOPBAR
============================ */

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

/* ============================
   CONTENT
============================ */

.content {
    padding: 30px;
}

/* ============================
   BREADCRUMB
============================ */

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

/* ============================
   ALERT
============================ */

.alert {
    max-width: 750px;

    margin: 0 auto 20px;

    padding: 13px 16px;

    border-radius: 10px;

    font-size: 13px;

    font-weight: 500;
}

.alert-success {
    color: #166534;

    background: #dcfce7;

    border: 1px solid #bbf7d0;
}

.alert-error {
    color: #991b1b;

    background: #fee2e2;

    border: 1px solid #fecaca;
}

/* ============================
   FORM CARD
============================ */

.form-card {
    max-width: 750px;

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

    display: flex;

    align-items: center;
    justify-content: center;

    background: #eff6ff;

    color: #2563eb;

    font-size: 23px;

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

/* ============================
   FORM BODY
============================ */

.form-body {
    padding: 30px;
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

.help-text {
    margin-top: 7px;

    font-size: 11px;

    color: #94a3b8;
}

/* ============================
   ID DISPLAY
============================ */

.id-box {
    display: flex;

    align-items: center;

    justify-content: space-between;

    background: #f8fafc;

    border: 1px solid #e5e7eb;

    border-radius: 10px;

    min-height: 50px;

    padding: 0 15px;
}

.id-label {
    color: #64748b;

    font-size: 13px;
}

.id-value {
    color: #111827;

    font-weight: 700;

    font-size: 13px;
}

/* ============================
   ACTIONS
============================ */

.form-actions {
    display: flex;

    justify-content: flex-end;

    gap: 12px;

    margin-top: 28px;

    padding-top: 22px;

    border-top: 1px solid #eef2f7;
}

.btn {
    min-width: 125px;

    height: 46px;

    border-radius: 9px;

    border: none;

    padding: 0 20px;

    font-size: 13px;

    font-weight: 600;

    cursor: pointer;

    text-decoration: none;

    display: inline-flex;

    justify-content: center;

    align-items: center;

    transition: 0.3s;
}

.btn-cancel {
    color: #475569;

    background: #f1f5f9;
}

.btn-cancel:hover {
    background: #e2e8f0;
}

.btn-update {
    color: white;

    background: linear-gradient(
        135deg,
        #2563eb,
        #1d4ed8
    );
}

.btn-update:hover {
    transform: translateY(-1px);

    box-shadow:
        0 8px 20px rgba(37,99,235,0.25);
}

/* ============================
   RESPONSIVE
============================ */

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

<!-- ============================
     SIDEBAR
============================ -->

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
       class="nav-link active">

        <span class="nav-icon">▦</span>

        Departments

    </a>


    <a href="employee-list.jsp"
       class="nav-link">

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


<!-- ============================
     MAIN
============================ -->

<div class="main">

    <!-- TOPBAR -->

    <div class="topbar">

        <div class="page-heading">

            <h2>Edit Department</h2>

            <p>
                Update department information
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
                            adminName.substring(0, 1).toUpperCase()
                        );

                    } else {

                        out.print("A");
                    }
                %>

            </div>

        </div>

    </div>


    <!-- CONTENT -->

    <div class="content">


        <!-- BREADCRUMB -->

        <div class="breadcrumb">

            <a href="admin-dashboard.jsp">
                Dashboard
            </a>

            <span>›</span>

            <a href="department-list.jsp">
                Departments
            </a>

            <span>›</span>

            <span>Edit Department</span>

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


        <!-- FORM CARD -->

        <div class="form-card">


            <!-- HEADER -->

            <div class="form-header">

                <div class="header-icon">
                    ✎
                </div>

                <div class="header-text">

                    <h3>
                        Update Department
                    </h3>

                    <p>
                        Modify the department information below.
                    </p>

                </div>

            </div>


            <!-- BODY -->

            <div class="form-body">


                <form
                    action="<%= request.getContextPath() %>/DepartmentServlet"
                    method="post"
                    onsubmit="return validateForm()">


                    <input type="hidden"
                           name="action"
                           value="update">


                    <input type="hidden"
                           name="deptId"
                           value="<%= department.getDeptId() %>">


                    <!-- Department ID -->

                    <div class="form-group">

                        <label class="form-label">
                            Department ID
                        </label>

                        <div class="id-box">

                            <span class="id-label">
                                Department ID
                            </span>

                            <span class="id-value">
                                #<%= department.getDeptId() %>
                            </span>

                        </div>

                    </div>


                    <!-- Department Name -->

                    <div class="form-group">

                        <label class="form-label">

                            Department Name

                            <span class="required">
                                *
                            </span>

                        </label>


                        <input
                            type="text"
                            name="deptName"
                            id="deptName"
                            class="form-control"
                            value="<%= department.getDeptName() %>"
                            maxlength="100"
                            autocomplete="off"
                            required>


                        <div class="help-text">

                            Enter a unique department name.

                        </div>

                    </div>


                    <!-- ACTIONS -->

                    <div class="form-actions">

                        <a
                            href="department-list.jsp"
                            class="btn btn-cancel">

                            Cancel

                        </a>


                        <button
                            type="submit"
                            class="btn btn-update">

                            Update Department

                        </button>

                    </div>


                </form>

            </div>

        </div>

    </div>

</div>


<!-- ============================
     JAVASCRIPT
============================ -->

<script>

function validateForm() {

    const input =
        document.getElementById("deptName");

    const name =
        input.value.trim();

    if (name === "") {

        alert("Please enter department name.");

        input.focus();

        return false;
    }

    if (name.length < 2) {

        alert(
            "Department name must contain at least 2 characters."
        );

        input.focus();

        return false;
    }

    if (!/[a-zA-Z]/.test(name)) {

        alert(
            "Department name must contain letters."
        );

        input.focus();

        return false;
    }

    return true;
}

</script>

</body>

</html>