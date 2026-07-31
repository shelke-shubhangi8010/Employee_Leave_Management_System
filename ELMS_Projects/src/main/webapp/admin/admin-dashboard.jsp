<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="model.Admin" %>
<%@ page import="dao.EmployeeDAO" %>
<%@ page import="dao.DepartmentDao" %>
<%@ page import="dao.LeaveDAO" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="model.LeaveRequest" %>
<%@ page import="model.Employee" %>

<%
    // =========================================================
    // ADMIN SESSION CHECK
    // =========================================================

    Admin admin =
        (Admin) session.getAttribute("admin");

    if (admin == null) {

        response.sendRedirect(
            request.getContextPath()
            + "/admin-login.jsp"
        );

        return;
    }


    // =========================================================
    // DAO OBJECTS
    // =========================================================

    EmployeeDAO employeeDAO =
        new EmployeeDAO();

    DepartmentDao departmentDAO =
        new DepartmentDao();

    LeaveDAO leaveDAO =
        new LeaveDAO();


    // =========================================================
    // DASHBOARD COUNTS
    // =========================================================

    int totalEmployees =
        employeeDAO.getEmployeeCount();

    int totalDepartments =
        departmentDAO.getDepartmentCount();

    int pendingLeaves =
        leaveDAO.getPendingLeaveCount();

    int approvedLeaves =
        leaveDAO.getApprovedLeaveCount();


    // =========================================================
    // RECENT LEAVE REQUESTS
    // =========================================================

    ArrayList<LeaveRequest> recentLeaves =
        leaveDAO.getAllLeaves();


    // Show only latest 5
    int recentCount = 0;
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard | ELMS</title>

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
   STAT CARDS
========================================================= */

.cards {

    display: grid;

    grid-template-columns:
        repeat(4, 1fr);

    gap: 20px;

    margin-bottom: 28px;
}

.stat-card {

    background: white;

    padding: 22px;

    border-radius: 15px;

    border: 1px solid #e5e7eb;

    transition: 0.3s;
}

.stat-card:hover {

    transform: translateY(-4px);

    box-shadow:
        0 12px 25px rgba(15,23,42,0.08);
}

.stat-top {

    display: flex;

    justify-content: space-between;

    align-items: center;

    margin-bottom: 18px;
}

.stat-icon {

    width: 45px;
    height: 45px;

    border-radius: 12px;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 20px;

    background: #eff6ff;

    color: #2563eb;
}

.stat-title {

    color: #64748b;

    font-size: 12px;
}

.stat-value {

    font-size: 28px;

    font-weight: 700;

    color: #111827;

    margin-top: 4px;
}

.stat-bottom {

    margin-top: 8px;

    color: #94a3b8;

    font-size: 11px;
}

/* =========================================================
   SECTION
========================================================= */

.section {

    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 15px;

    padding: 22px;

    margin-bottom: 25px;
}

.section-header {

    display: flex;

    justify-content: space-between;

    align-items: center;

    margin-bottom: 20px;
}

.section-title {

    font-size: 17px;

    font-weight: 700;
}

.view-all {

    color: #2563eb;

    font-size: 12px;

    text-decoration: none;

    font-weight: 600;
}

/* =========================================================
   TABLE
========================================================= */

.table-wrapper {

    overflow-x: auto;
}

table {

    width: 100%;

    border-collapse: collapse;

    min-width: 700px;
}

thead {

    background: #f8fafc;
}

th {

    padding: 13px 15px;

    text-align: left;

    font-size: 12px;

    color: #64748b;

    font-weight: 600;
}

td {

    padding: 14px 15px;

    border-top:
        1px solid #eef2f7;

    font-size: 12px;

    color: #334155;
}

tbody tr:hover {

    background: #f8fafc;
}

.employee-name {

    font-weight: 600;

    color: #111827;
}

.employee-code {

    color: #94a3b8;

    font-size: 10px;

    margin-top: 3px;
}

.status {

    display: inline-block;

    padding: 5px 10px;

    border-radius: 20px;

    font-size: 10px;

    font-weight: 700;
}

.pending {

    background: #fef3c7;

    color: #92400e;
}

.approved {

    background: #dcfce7;

    color: #166534;
}

.rejected {

    background: #fee2e2;

    color: #991b1b;
}

/* =========================================================
   QUICK ACTIONS
========================================================= */

.actions {

    display: grid;

    grid-template-columns:
        repeat(3, 1fr);

    gap: 15px;
}

.action {

    text-decoration: none;

    padding: 18px;

    border: 1px solid #e5e7eb;

    border-radius: 12px;

    color: #1e293b;

    transition: 0.3s;
}

.action:hover {

    border-color: #2563eb;

    background: #eff6ff;

    transform: translateY(-2px);
}

.action-icon {

    font-size: 23px;

    margin-bottom: 10px;
}

.action-title {

    font-size: 14px;

    font-weight: 700;
}

.action-description {

    font-size: 11px;

    color: #64748b;

    margin-top: 5px;
}

/* =========================================================
   EMPTY
========================================================= */

.empty-state {

    padding: 35px;

    text-align: center;

    color: #94a3b8;

    font-size: 12px;
}

/* =========================================================
   RESPONSIVE
========================================================= */

@media (max-width: 1100px) {

    .cards {

        grid-template-columns:
            repeat(2, 1fr);
    }

    .actions {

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

    .cards,
    .actions {

        grid-template-columns: 1fr;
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
       class="nav-link active">

        <span class="nav-icon">⌂</span>

        Dashboard

    </a>


    <a href="department-list.jsp"
       class="nav-link">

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


    <a
        href="<%= request.getContextPath() %>/LogoutServlet?role=admin"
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

            <h2>
                Admin Dashboard
            </h2>

            <p>
                Overview of employees and leave management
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
                    String adminName =
                        admin.getName();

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


    <!-- CONTENT -->

    <div class="content">


        <!-- WELCOME -->

        <div class="welcome-card">

            <h2>
                Welcome back, <%= admin.getName() %> 👋
            </h2>

            <p>
                Here's your current Employee Leave Management
                System overview.
            </p>

        </div>


        <!-- =================================================
             STAT CARDS
        ================================================== -->

        <div class="cards">


            <!-- Employees -->

            <div class="stat-card">

                <div class="stat-top">

                    <div>

                        <div class="stat-title">
                            Total Employees
                        </div>

                        <div class="stat-value">
                            <%= totalEmployees %>
                        </div>

                    </div>

                    <div class="stat-icon">
                        ♙
                    </div>

                </div>

                <div class="stat-bottom">
                    Registered employees
                </div>

            </div>


            <!-- Departments -->

            <div class="stat-card">

                <div class="stat-top">

                    <div>

                        <div class="stat-title">
                            Departments
                        </div>

                        <div class="stat-value">
                            <%= totalDepartments %>
                        </div>

                    </div>

                    <div class="stat-icon">
                        ▦
                    </div>

                </div>

                <div class="stat-bottom">
                    Organization departments
                </div>

            </div>


            <!-- Pending -->

            <div class="stat-card">

                <div class="stat-top">

                    <div>

                        <div class="stat-title">
                            Pending Leaves
                        </div>

                        <div class="stat-value">
                            <%= pendingLeaves %>
                        </div>

                    </div>

                    <div class="stat-icon">
                        ◷
                    </div>

                </div>

                <div class="stat-bottom">
                    Awaiting admin review
                </div>

            </div>


            <!-- Approved -->

            <div class="stat-card">

                <div class="stat-top">

                    <div>

                        <div class="stat-title">
                            Approved Leaves
                        </div>

                        <div class="stat-value">
                            <%= approvedLeaves %>
                        </div>

                    </div>

                    <div class="stat-icon">
                        ✓
                    </div>

                </div>

                <div class="stat-bottom">
                    Approved requests
                </div>

            </div>

        </div>


        <!-- =================================================
             RECENT REQUESTS
        ================================================== -->

        <div class="section">


            <div class="section-header">

                <div class="section-title">
                    Recent Leave Requests
                </div>

                <a href="leave-requests.jsp"
                   class="view-all">

                    View All

                </a>

            </div>


            <div class="table-wrapper">

                <table>

                    <thead>

                        <tr>

                            <th>
                                Employee
                            </th>

                            <th>
                                Leave Type
                            </th>

                            <th>
                                From
                            </th>

                            <th>
                                To
                            </th>

                            <th>
                                Status
                            </th>

                        </tr>

                    </thead>


                    <tbody>

                    <%
                        if (recentLeaves != null
                                && !recentLeaves.isEmpty()) {

                            for (LeaveRequest leave :
                                    recentLeaves) {

                                if (recentCount >= 5) {
                                    break;
                                }

                                recentCount++;

                                Employee emp =
                                    employeeDAO
                                    .getEmployeeByCode(
                                        leave.getEmployeeCode()
                                    );

                                String employeeName =
                                    leave.getEmployeeCode();

                                if (emp != null) {
                                    employeeName =
                                        emp.getName();
                                }

                                String status =
                                    leave.getStatus();

                                String statusClass =
                                    "pending";

                                if ("Approved"
                                        .equalsIgnoreCase(status)) {

                                    statusClass =
                                        "approved";

                                } else if ("Rejected"
                                        .equalsIgnoreCase(status)) {

                                    statusClass =
                                        "rejected";
                                }
                    %>

                        <tr>

                            <td>

                                <div class="employee-name">
                                    <%= employeeName %>
                                </div>

                                <div class="employee-code">
                                    <%= leave.getEmployeeCode() %>
                                </div>

                            </td>

                            <td>
                                <%= leave.getLeaveType() %>
                            </td>

                            <td>
                                <%= leave.getFromDate() %>
                            </td>

                            <td>
                                <%= leave.getToDate() %>
                            </td>

                            <td>

                                <span class="status <%= statusClass %>">

                                    <%= status %>

                                </span>

                            </td>

                        </tr>

                    <%
                            }

                        } else {
                    %>

                        <tr>

                            <td colspan="5">

                                <div class="empty-state">
                                    No leave requests available.
                                </div>

                            </td>

                        </tr>

                    <%
                        }
                    %>

                    </tbody>

                </table>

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

            </div>


            <div class="actions">


                <a href="add-department.jsp"
                   class="action">

                    <div class="action-icon">
                        ＋
                    </div>

                    <div class="action-title">
                        Add Department
                    </div>

                    <div class="action-description">
                        Create a new department.
                    </div>

                </a>


                <a href="add-employee.jsp"
                   class="action">

                    <div class="action-icon">
                        ♙
                    </div>

                    <div class="action-title">
                        Add Employee
                    </div>

                    <div class="action-description">
                        Register a new employee.
                    </div>

                </a>


                <a href="leave-requests.jsp"
                   class="action">

                    <div class="action-icon">
                        ▤
                    </div>

                    <div class="action-title">
                        Review Leaves
                    </div>

                    <div class="action-description">
                        Approve or reject leave requests.
                    </div>

                </a>

            </div>

        </div>


    </div>

</div>

</body>

</html>