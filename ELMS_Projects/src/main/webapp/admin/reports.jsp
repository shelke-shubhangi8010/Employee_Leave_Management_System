<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="model.Admin" %>
<%@ page import="model.LeaveRequest" %>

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
    // DATA FROM SERVLET
    // =========================================================

    ArrayList<LeaveRequest> reports =
        (ArrayList<LeaveRequest>)
        request.getAttribute("leaveReports");

    Integer totalReports =
        (Integer)
        request.getAttribute("totalReports");

    Integer pendingReports =
        (Integer)
        request.getAttribute("pendingReports");

    Integer approvedReports =
        (Integer)
        request.getAttribute("approvedReports");

    Integer rejectedReports =
        (Integer)
        request.getAttribute("rejectedReports");

    String employeeCodeFilter =
        (String)
        request.getAttribute("employeeCodeFilter");

    String statusFilter =
        (String)
        request.getAttribute("statusFilter");

    String fromDateFilter =
        (String)
        request.getAttribute("fromDateFilter");

    String toDateFilter =
        (String)
        request.getAttribute("toDateFilter");

    String reportError =
        (String)
        request.getAttribute("reportError");


    // =========================================================
    // DEFAULT VALUES
    // =========================================================

    if (reports == null) {

        reports =
            new ArrayList<LeaveRequest>();

        totalReports = 0;
        pendingReports = 0;
        approvedReports = 0;
        rejectedReports = 0;
    }

    if (employeeCodeFilter == null) {
        employeeCodeFilter = "";
    }

    if (statusFilter == null) {
        statusFilter = "";
    }

    if (fromDateFilter == null) {
        fromDateFilter = "";
    }

    if (toDateFilter == null) {
        toDateFilter = "";
    }

%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Leave Reports | ELMS</title>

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
   PAGE HEADER
========================================================= */

.page-header {

    margin-bottom: 22px;
}

.page-header h3 {

    font-size: 20px;

    color: #111827;
}

.page-header p {

    font-size: 12px;

    color: #64748b;

    margin-top: 4px;
}


/* =========================================================
   FILTER CARD
========================================================= */

.filter-card {

    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 16px;

    padding: 22px;

    margin-bottom: 22px;

    box-shadow:
        0 8px 25px rgba(15,23,42,0.04);
}

.filter-title {

    font-size: 16px;

    font-weight: 700;

    color: #111827;

    margin-bottom: 18px;
}

.filter-grid {

    display: grid;

    grid-template-columns:
        repeat(4, 1fr);

    gap: 15px;
}

.form-group label {

    display: block;

    color: #374151;

    font-size: 12px;

    font-weight: 600;

    margin-bottom: 7px;
}

.form-control {

    width: 100%;

    height: 44px;

    border: 1px solid #dbe2ea;

    border-radius: 9px;

    padding: 0 12px;

    background: #f8fafc;

    outline: none;

    font-size: 12px;

    color: #334155;
}

.form-control:focus {

    border-color: #2563eb;

    background: white;

    box-shadow:
        0 0 0 3px rgba(37,99,235,0.08);
}

.filter-actions {

    display: flex;

    gap: 10px;

    align-items: flex-end;
}

.btn {

    height: 44px;

    padding: 0 18px;

    border: none;

    border-radius: 9px;

    font-size: 12px;

    font-weight: 700;

    cursor: pointer;

    text-decoration: none;

    display: inline-flex;

    align-items: center;

    justify-content: center;
}

.btn-primary {

    background: #2563eb;

    color: white;
}

.btn-primary:hover {

    background: #1d4ed8;
}

.btn-reset {

    background: #f1f5f9;

    color: #475569;
}

.btn-reset:hover {

    background: #e2e8f0;
}


/* =========================================================
   ERROR
========================================================= */

.error-box {

    background: #fee2e2;

    color: #991b1b;

    border: 1px solid #fecaca;

    padding: 12px 15px;

    border-radius: 9px;

    margin-bottom: 20px;

    font-size: 12px;
}


/* =========================================================
   SUMMARY
========================================================= */

.summary-grid {

    display: grid;

    grid-template-columns:
        repeat(4, 1fr);

    gap: 18px;

    margin-bottom: 22px;
}

.summary-card {

    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 14px;

    padding: 18px;
}

.summary-label {

    color: #64748b;

    font-size: 11px;

    margin-bottom: 7px;
}

.summary-value {

    color: #111827;

    font-size: 25px;

    font-weight: 700;
}


/* =========================================================
   REPORT TABLE
========================================================= */

.card {

    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 16px;

    overflow: hidden;

    box-shadow:
        0 8px 25px rgba(15,23,42,0.04);
}

.table-header {

    padding: 18px 20px;

    display: flex;

    justify-content: space-between;

    align-items: center;

    border-bottom:
        1px solid #eef2f7;
}

.table-title {

    font-size: 15px;

    font-weight: 700;

    color: #111827;
}

.table-count {

    font-size: 11px;

    color: #64748b;
}

.table-wrapper {

    overflow-x: auto;
}

table {

    width: 100%;

    min-width: 900px;

    border-collapse:
        collapse;
}

thead {

    background: #f8fafc;
}

th {

    padding: 13px 15px;

    text-align: left;

    font-size: 11px;

    color: #64748b;

    font-weight: 600;
}

td {

    padding: 14px 15px;

    border-top:
        1px solid #eef2f7;

    font-size: 12px;

    color: #334155;

    vertical-align: top;
}

tbody tr:hover {

    background: #f8fafc;
}


/* =========================================================
   STATUS
========================================================= */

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
   EMPTY
========================================================= */

.empty-state {

    text-align: center;

    padding: 60px 20px;

    color: #94a3b8;

    font-size: 12px;
}


/* =========================================================
   PRINT
========================================================= */

@media print {

    .sidebar,
    .topbar,
    .filter-card {

        display: none !important;
    }

    .main {

        margin-left: 0;
    }

    .content {

        padding: 0;
    }

    .card,
    .summary-card {

        box-shadow: none;

        border: 1px solid #ddd;
    }
}


/* =========================================================
   RESPONSIVE
========================================================= */

@media (max-width: 1050px) {

    .filter-grid {

        grid-template-columns:
            repeat(2, 1fr);
    }

    .summary-grid {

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

    .filter-grid,
    .summary-grid {

        grid-template-columns: 1fr;
    }

    .filter-actions {

        flex-direction: column;

        align-items: stretch;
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
       class="nav-link active">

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
                Leave Reports
            </h2>

            <p>
                Analyze employee leave applications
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


        <!-- HEADER -->

        <div class="page-header">

            <h3>
                Leave Report
            </h3>

            <p>
                Filter leave records and view a detailed report.
            </p>

        </div>


        <!-- ERROR -->

        <%
            if (reportError != null
                    && !reportError.trim().isEmpty()) {
        %>

            <div class="error-box">
                ⚠ <%= reportError %>
            </div>

        <%
            }
        %>


        <!-- =================================================
             FILTER FORM
        ================================================== -->

        <div class="filter-card">


            <div class="filter-title">
                Report Filters
            </div>


            <form
                action="<%= request.getContextPath() %>/LeaveReportServlet"
                method="get">


                <div class="filter-grid">


                    <!-- Employee Code -->

                    <div class="form-group">

                        <label>
                            Employee Code
                        </label>

                        <input
                            type="text"
                            name="employeeCode"
                            class="form-control"
                            placeholder="e.g. EMP001"
                            value="<%= employeeCodeFilter %>">

                    </div>


                    <!-- Status -->

                    <div class="form-group">

                        <label>
                            Status
                        </label>

                        <select
                            name="status"
                            class="form-control">

                            <option value="">
                                All Status
                            </option>

                            <option
                                value="Pending"
                                <%= "Pending".equalsIgnoreCase(
                                    statusFilter)
                                    ? "selected"
                                    : "" %>>

                                Pending

                            </option>

                            <option
                                value="Approved"
                                <%= "Approved".equalsIgnoreCase(
                                    statusFilter)
                                    ? "selected"
                                    : "" %>>

                                Approved

                            </option>

                            <option
                                value="Rejected"
                                <%= "Rejected".equalsIgnoreCase(
                                    statusFilter)
                                    ? "selected"
                                    : "" %>>

                                Rejected

                            </option>

                        </select>

                    </div>


                    <!-- From Date -->

                    <div class="form-group">

                        <label>
                            From Date
                        </label>

                        <input
                            type="date"
                            name="fromDate"
                            class="form-control"
                            value="<%= fromDateFilter %>">

                    </div>


                    <!-- To Date -->

                    <div class="form-group">

                        <label>
                            To Date
                        </label>

                        <input
                            type="date"
                            name="toDate"
                            class="form-control"
                            value="<%= toDateFilter %>">

                    </div>


                </div>


                <div class="filter-actions"
                     style="margin-top:15px;">


                    <button
                        type="submit"
                        class="btn btn-primary">

                        Generate Report

                    </button>


                    <a
                        href="<%= request.getContextPath() %>/LeaveReportServlet"
                        class="btn btn-reset">

                        Reset

                    </a>


                    <button
                        type="button"
                        class="btn btn-reset"
                        onclick="window.print()">

                        Print Report

                    </button>

                </div>


            </form>

        </div>


        <!-- =================================================
             SUMMARY
        ================================================== -->

        <div class="summary-grid">


            <div class="summary-card">

                <div class="summary-label">
                    Total Requests
                </div>

                <div class="summary-value">
                    <%= totalReports %>
                </div>

            </div>


            <div class="summary-card">

                <div class="summary-label">
                    Pending
                </div>

                <div class="summary-value">
                    <%= pendingReports %>
                </div>

            </div>


            <div class="summary-card">

                <div class="summary-label">
                    Approved
                </div>

                <div class="summary-value">
                    <%= approvedReports %>
                </div>

            </div>


            <div class="summary-card">

                <div class="summary-label">
                    Rejected
                </div>

                <div class="summary-value">
                    <%= rejectedReports %>
                </div>

            </div>

        </div>


        <!-- =================================================
             REPORT TABLE
        ================================================== -->

        <div class="card">


            <div class="table-header">

                <div class="table-title">
                    Leave Report Details
                </div>

                <div class="table-count">
                    <%= totalReports %> record(s)
                </div>

            </div>


            <div class="table-wrapper">

                <table>

                    <thead>

                        <tr>

                            <th>
                                #
                            </th>

                            <th>
                                Employee Code
                            </th>

                            <th>
                                Leave Type
                            </th>

                            <th>
                                From Date
                            </th>

                            <th>
                                To Date
                            </th>

                            <th>
                                Reason
                            </th>

                            <th>
                                Status
                            </th>

                            <th>
                                Admin Comment
                            </th>

                        </tr>

                    </thead>


                    <tbody>

                    <%
                        if (reports != null
                                && !reports.isEmpty()) {

                            int count = 1;

                            for (LeaveRequest leave :
                                    reports) {

                                String status =
                                    leave.getStatus();

                                String statusClass =
                                    "pending";

                                if ("Approved".equalsIgnoreCase(
                                        status)) {

                                    statusClass =
                                        "approved";

                                } else if ("Rejected".equalsIgnoreCase(
                                        status)) {

                                    statusClass =
                                        "rejected";
                                }

                                String comment =
                                    leave.getAdminComment();

                                if (comment == null
                                        || comment.trim().isEmpty()) {

                                    comment =
                                        "No feedback";
                                }

                    %>

                        <tr>

                            <td>
                                <%= count++ %>
                            </td>

                            <td>
                                <strong>
                                    <%= leave.getEmployeeCode() %>
                                </strong>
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
                                <%= leave.getReason() %>
                            </td>

                            <td>

                                <span class="status <%= statusClass %>">

                                    <%= status %>

                                </span>

                            </td>

                            <td>
                                <%= comment %>
                            </td>

                        </tr>

                    <%
                            }

                        } else {
                    %>

                        <tr>

                            <td colspan="8">

                                <div class="empty-state">

                                    No leave records found
                                    for the selected filters.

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


    </div>

</div>

</body>

</html>