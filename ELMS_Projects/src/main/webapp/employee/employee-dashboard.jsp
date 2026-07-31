<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="model.Employee" %>
<%@ page import="model.Department" %>
<%@ page import="dao.DepartmentDao" %>
<%@ page import="dao.LeaveDAO" %>

<%
    // =========================================================
    // EMPLOYEE SESSION CHECK
    // =========================================================

    Employee employee =
        (Employee) session.getAttribute("employee");

    if (employee == null) {

        response.sendRedirect(
            request.getContextPath()
            + "/employee-login.jsp"
        );

        return;
    }


    // =========================================================
    // DEPARTMENT
    // =========================================================

    String departmentName =
        "Not Assigned";

    try {

        DepartmentDao departmentDAO =
            new DepartmentDao();

        Department department =
            departmentDAO.getDepartmentById(
                employee.getDepartmentId()
            );

        if (department != null) {

            departmentName =
                department.getDeptName();
        }

    } catch (Exception e) {

        e.printStackTrace();
    }


    // =========================================================
    // LEAVE COUNTS
    // =========================================================

    LeaveDAO leaveDAO =
        new LeaveDAO();

    int totalLeaves =
        leaveDAO.getEmployeeTotalLeaveCount(
            employee.getEmployeeCode()
        );

    int pendingLeaves =
        leaveDAO.getEmployeePendingLeaveCount(
            employee.getEmployeeCode()
        );

    int approvedLeaves =
        leaveDAO.getEmployeeApprovedLeaveCount(
            employee.getEmployeeCode()
        );

    int rejectedLeaves =
        leaveDAO.getEmployeeRejectedLeaveCount(
            employee.getEmployeeCode()
        );


    // =========================================================
    // INITIAL
    // =========================================================

    String employeeName =
        employee.getName();

    String initial =
        "E";

    if (employeeName != null
            && !employeeName.trim().isEmpty()) {

        initial =
            employeeName
            .substring(0, 1)
            .toUpperCase();
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Employee Dashboard | ELMS</title>

<style>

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

    align-items: center;

    justify-content: center;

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

    border-bottom:
        1px solid #e5e7eb;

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

.employee-info {
    display: flex;

    align-items: center;

    gap: 12px;
}

.employee-details {
    text-align: right;
}

.employee-name-top {
    font-size: 14px;

    font-weight: 600;
}

.employee-role {
    font-size: 11px;

    color: #64748b;
}

.employee-avatar {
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
   WELCOME
========================================================= */

.welcome-card {
    background:
        linear-gradient(
            135deg,
            #2563eb,
            #1d4ed8
        );

    color: white;

    padding: 27px 30px;

    border-radius: 17px;

    margin-bottom: 25px;

    box-shadow:
        0 12px 30px rgba(37,99,235,0.18);
}

.welcome-card h2 {
    font-size: 24px;

    margin-bottom: 8px;
}

.welcome-card p {
    color: #dbeafe;

    font-size: 13px;
}

/* =========================================================
   EMPLOYEE INFORMATION
========================================================= */

.info-card {
    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 15px;

    padding: 22px;

    margin-bottom: 25px;

    box-shadow:
        0 7px 20px rgba(15,23,42,0.03);
}

.info-header {
    margin-bottom: 18px;
}

.info-header h3 {
    font-size: 17px;

    color: #111827;

    margin-bottom: 4px;
}

.info-header p {
    font-size: 11px;

    color: #94a3b8;
}

.info-grid {
    display: grid;

    grid-template-columns:
        repeat(4, 1fr);

    gap: 15px;
}

.info-item {
    background: #f8fafc;

    border: 1px solid #eef2f7;

    border-radius: 11px;

    padding: 14px;
}

.info-label {
    color: #94a3b8;

    font-size: 10px;

    text-transform: uppercase;

    margin-bottom: 6px;

    letter-spacing: 0.4px;
}

.info-value {
    color: #1e293b;

    font-size: 13px;

    font-weight: 600;
}

/* =========================================================
   STATISTICS
========================================================= */

.stat-grid {
    display: grid;

    grid-template-columns:
        repeat(4, 1fr);

    gap: 20px;

    margin-bottom: 28px;
}

.stat-card {
    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 15px;

    padding: 22px;

    transition: 0.3s;
}

.stat-card:hover {
    transform: translateY(-4px);

    box-shadow:
        0 12px 25px rgba(15,23,42,0.08);
}

.stat-top {
    display: flex;

    align-items: center;

    justify-content: space-between;

    margin-bottom: 18px;
}

.stat-title {
    font-size: 12px;

    color: #64748b;
}

.stat-value {
    font-size: 29px;

    font-weight: 700;

    color: #111827;

    margin-top: 5px;
}

.stat-icon {
    width: 46px;
    height: 46px;

    border-radius: 12px;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 20px;

    background: #eff6ff;

    color: #2563eb;
}

.stat-note {
    font-size: 10px;

    color: #94a3b8;
}

/* =========================================================
   QUICK ACTIONS
========================================================= */

.section {
    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 15px;

    padding: 22px;

    margin-bottom: 25px;
}

.section-header {
    margin-bottom: 18px;
}

.section-title {
    font-size: 17px;

    font-weight: 700;

    color: #111827;
}

.section-subtitle {
    font-size: 11px;

    color: #94a3b8;

    margin-top: 4px;
}

.action-grid {
    display: grid;

    grid-template-columns:
        repeat(3, 1fr);

    gap: 15px;
}

.action-card {
    text-decoration: none;

    border: 1px solid #e5e7eb;

    border-radius: 12px;

    padding: 18px;

    color: #1e293b;

    transition: 0.3s;
}

.action-card:hover {
    background: #eff6ff;

    border-color: #93c5fd;

    transform: translateY(-2px);
}

.action-icon {
    width: 44px;
    height: 44px;

    border-radius: 11px;

    background: #eff6ff;

    color: #2563eb;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 20px;

    margin-bottom: 12px;
}

.action-title {
    font-size: 13px;

    font-weight: 700;

    margin-bottom: 5px;
}

.action-description {
    font-size: 10px;

    color: #94a3b8;

    line-height: 1.5;
}

/* =========================================================
   NOTICE
========================================================= */

.notice {
    display: flex;

    gap: 12px;

    align-items: flex-start;

    background: #eff6ff;

    border: 1px solid #bfdbfe;

    border-radius: 12px;

    padding: 15px 17px;
}

.notice-icon {
    width: 32px;
    height: 32px;

    border-radius: 8px;

    background: #dbeafe;

    color: #2563eb;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 15px;

    flex-shrink: 0;
}

.notice-title {
    color: #1d4ed8;

    font-size: 12px;

    font-weight: 700;

    margin-bottom: 4px;
}

.notice-text {
    color: #475569;

    font-size: 11px;

    line-height: 1.6;
}

/* =========================================================
   RESPONSIVE
========================================================= */

@media (max-width: 1100px) {

    .stat-grid {

        grid-template-columns:
            repeat(2, 1fr);
    }

    .info-grid {

        grid-template-columns:
            repeat(2, 1fr);
    }

    .action-grid {

        grid-template-columns:
            repeat(2, 1fr);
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

    .employee-details {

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

    .stat-grid,
    .info-grid,
    .action-grid {

        grid-template-columns: 1fr;
    }

    .welcome-card {

        padding: 22px;
    }

    .welcome-card h2 {

        font-size: 20px;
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
            E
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


    <a href="employee-dashboard.jsp"
       class="nav-link active">

        <span class="nav-icon">
            ⌂
        </span>

        Dashboard

    </a>


    <a href="apply-leave.jsp"
       class="nav-link">

        <span class="nav-icon">
            ＋
        </span>

        Apply Leave

    </a>


    <a href="my-leaves.jsp"
       class="nav-link">

        <span class="nav-icon">
            ▤
        </span>

        My Leave Requests

    </a>


    <div class="nav-title">
        My Account
    </div>


    <a href="profile.jsp"
       class="nav-link">

        <span class="nav-icon">
            ◯
        </span>

        My Profile

    </a>


    <a href="change-password.jsp"
       class="nav-link">

        <span class="nav-icon">
            🔒
        </span>

        Change Password

    </a>


    <a
        href="<%= request.getContextPath() %>/LogoutServlet?role=employee"
        class="nav-link logout-link">

        <span class="nav-icon">
            ⇥
        </span>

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

            <h2>
                Employee Dashboard
            </h2>

            <p>
                Manage your leave requests and profile
            </p>

        </div>


        <div class="employee-info">

            <div class="employee-details">

                <div class="employee-name-top">
                    <%= employee.getName() %>
                </div>

                <div class="employee-role">
                    <%= employee.getDesignation() %>
                </div>

            </div>


            <div class="employee-avatar">
                <%= initial %>
            </div>

        </div>

    </div>


    <!-- CONTENT -->

    <div class="content">


        <!-- WELCOME -->

        <div class="welcome-card">

            <h2>
                Welcome back, <%= employee.getName() %> 👋
            </h2>

            <p>
                Keep track of your leave applications,
                approvals and admin feedback from one place.
            </p>

        </div>


        <!-- =================================================
             INFORMATION
        ================================================== -->

        <div class="info-card">

            <div class="info-header">

                <h3>
                    My Information
                </h3>

                <p>
                    Your registered employee details
                </p>

            </div>


            <div class="info-grid">


                <div class="info-item">

                    <div class="info-label">
                        Employee Code
                    </div>

                    <div class="info-value">
                        <%= employee.getEmployeeCode() %>
                    </div>

                </div>


                <div class="info-item">

                    <div class="info-label">
                        Department
                    </div>

                    <div class="info-value">
                        <%= departmentName %>
                    </div>

                </div>


                <div class="info-item">

                    <div class="info-label">
                        Designation
                    </div>

                    <div class="info-value">
                        <%= employee.getDesignation() %>
                    </div>

                </div>


                <div class="info-item">

                    <div class="info-label">
                        Email
                    </div>

                    <div class="info-value">
                        <%= employee.getEmail() %>
                    </div>

                </div>

            </div>

        </div>


        <!-- =================================================
             DYNAMIC STATISTICS
        ================================================== -->

        <div class="stat-grid">


            <!-- TOTAL -->

            <div class="stat-card">

                <div class="stat-top">

                    <div>

                        <div class="stat-title">
                            Total Leave Requests
                        </div>

                        <div class="stat-value">
                            <%= totalLeaves %>
                        </div>

                    </div>

                    <div class="stat-icon">
                        ▤
                    </div>

                </div>

                <div class="stat-note">
                    All submitted requests
                </div>

            </div>


            <!-- PENDING -->

            <div class="stat-card">

                <div class="stat-top">

                    <div>

                        <div class="stat-title">
                            Pending
                        </div>

                        <div class="stat-value">
                            <%= pendingLeaves %>
                        </div>

                    </div>

                    <div class="stat-icon">
                        ◷
                    </div>

                </div>

                <div class="stat-note">
                    Awaiting admin review
                </div>

            </div>


            <!-- APPROVED -->

            <div class="stat-card">

                <div class="stat-top">

                    <div>

                        <div class="stat-title">
                            Approved
                        </div>

                        <div class="stat-value">
                            <%= approvedLeaves %>
                        </div>

                    </div>

                    <div class="stat-icon">
                        ✓
                    </div>

                </div>

                <div class="stat-note">
                    Approved requests
                </div>

            </div>


            <!-- REJECTED -->

            <div class="stat-card">

                <div class="stat-top">

                    <div>

                        <div class="stat-title">
                            Rejected
                        </div>

                        <div class="stat-value">
                            <%= rejectedLeaves %>
                        </div>

                    </div>

                    <div class="stat-icon">
                        ×
                    </div>

                </div>

                <div class="stat-note">
                    Rejected requests
                </div>

            </div>

        </div>


        <!-- =================================================
             QUICK ACTIONS
        ================================================== -->

        <div class="section">

            <div class="section-header">

                <div class="section-title">
                    Quick Actions
                </div>

                <div class="section-subtitle">
                    Frequently used employee features
                </div>

            </div>


            <div class="action-grid">


                <a
                    href="apply-leave.jsp"
                    class="action-card">

                    <div class="action-icon">
                        ＋
                    </div>

                    <div class="action-title">
                        Apply for Leave
                    </div>

                    <div class="action-description">
                        Submit a new leave request
                        with dates and reason.
                    </div>

                </a>


                <a
                    href="my-leaves.jsp"
                    class="action-card">

                    <div class="action-icon">
                        ▤
                    </div>

                    <div class="action-title">
                        My Leave Requests
                    </div>

                    <div class="action-description">
                        Check status and admin
                        feedback.
                    </div>

                </a>


                <a
                    href="profile.jsp"
                    class="action-card">

                    <div class="action-icon">
                        ◯
                    </div>

                    <div class="action-title">
                        My Profile
                    </div>

                    <div class="action-description">
                        View your employee
                        information.
                    </div>

                </a>

            </div>

        </div>


    </div>

</div>

</body>

</html>