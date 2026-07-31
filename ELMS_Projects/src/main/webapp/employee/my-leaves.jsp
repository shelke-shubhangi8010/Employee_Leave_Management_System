<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="dao.LeaveDAO" %>
<%@ page import="model.LeaveRequest" %>
<%@ page import="model.Employee" %>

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
    // GET EMPLOYEE LEAVE REQUESTS
    // =========================================================

    LeaveDAO leaveDAO = new LeaveDAO();

    ArrayList<LeaveRequest> leaves =
        leaveDAO.getEmployeeLeaves(
            employee.getEmployeeCode()
        );

    String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>My Leave Requests | ELMS</title>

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


/* =========================================================
   NAVIGATION
========================================================= */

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
   PAGE HEADER
========================================================= */

.page-header {

    display: flex;

    justify-content: space-between;

    align-items: center;

    margin-bottom: 22px;
}

.page-title h3 {

    font-size: 20px;

    color: #111827;
}

.page-title p {

    margin-top: 4px;

    font-size: 12px;

    color: #64748b;
}


/* =========================================================
   APPLY BUTTON
========================================================= */

.apply-btn {

    background:
        linear-gradient(
            135deg,
            #2563eb,
            #1d4ed8
        );

    color: white;

    text-decoration: none;

    padding: 11px 18px;

    border-radius: 9px;

    font-size: 13px;

    font-weight: 600;

    display: inline-flex;

    align-items: center;

    gap: 7px;

    transition: 0.3s;
}

.apply-btn:hover {

    transform: translateY(-1px);

    box-shadow:
        0 8px 20px rgba(37,99,235,0.25);
}


/* =========================================================
   ALERT
========================================================= */

.alert {

    margin-bottom: 20px;

    padding: 13px 16px;

    border-radius: 10px;

    font-size: 13px;

    font-weight: 500;
}

.alert-success {

    background: #dcfce7;

    color: #166534;

    border: 1px solid #bbf7d0;
}

.alert-error {

    background: #fee2e2;

    color: #991b1b;

    border: 1px solid #fecaca;
}


/* =========================================================
   SUMMARY CARDS
========================================================= */

.summary-grid {

    display: grid;

    grid-template-columns:
        repeat(4, 1fr);

    gap: 18px;

    margin-bottom: 25px;
}

.summary-card {

    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 14px;

    padding: 18px;

    box-shadow:
        0 6px 20px rgba(15,23,42,0.03);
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
   TABLE CARD
========================================================= */

.card {

    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 16px;

    overflow: hidden;

    box-shadow:
        0 8px 25px rgba(15,23,42,0.04);
}


/* =========================================================
   TOOLBAR
========================================================= */

.toolbar {

    padding: 18px 20px;

    display: flex;

    justify-content: space-between;

    align-items: center;

    border-bottom:
        1px solid #eef2f7;

    gap: 15px;
}

.total-text {

    color: #64748b;

    font-size: 13px;
}

.total-number {

    color: #111827;

    font-weight: 700;
}


/* =========================================================
   SEARCH
========================================================= */

.search-box {

    position: relative;

    width: 290px;
}

.search-box input {

    width: 100%;

    height: 42px;

    border: 1px solid #dbe2ea;

    border-radius: 9px;

    padding: 0 40px 0 14px;

    outline: none;

    background: #f8fafc;

    font-size: 13px;
}

.search-box input:focus {

    border-color: #2563eb;

    background: white;

    box-shadow:
        0 0 0 3px rgba(37,99,235,0.08);
}

.search-icon {

    position: absolute;

    right: 13px;

    top: 50%;

    transform: translateY(-50%);

    color: #94a3b8;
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

    min-width: 1000px;
}

thead {

    background: #f8fafc;
}

th {

    padding: 14px 16px;

    text-align: left;

    font-size: 12px;

    font-weight: 600;

    color: #64748b;

    white-space: nowrap;
}

td {

    padding: 16px;

    border-top:
        1px solid #eef2f7;

    vertical-align: top;

    font-size: 13px;

    color: #334155;
}

tbody tr {

    transition: 0.2s;
}

tbody tr:hover {

    background: #f8fafc;
}


/* =========================================================
   LEAVE TYPE
========================================================= */

.leave-type {

    font-weight: 600;

    color: #111827;

    white-space: nowrap;
}


/* =========================================================
   DATE
========================================================= */

.date-text {

    color: #475569;

    font-size: 12px;

    white-space: nowrap;
}


/* =========================================================
   REASON
========================================================= */

.reason-cell {

    max-width: 230px;

    color: #64748b;

    font-size: 12px;

    line-height: 1.5;
}


/* =========================================================
   STATUS
========================================================= */

.status {

    display: inline-block;

    padding: 6px 11px;

    border-radius: 20px;

    font-size: 10px;

    font-weight: 700;

    white-space: nowrap;
}

.status-pending {

    background: #fef3c7;

    color: #92400e;
}

.status-approved {

    background: #dcfce7;

    color: #166534;
}

.status-rejected {

    background: #fee2e2;

    color: #991b1b;
}


/* =========================================================
   ADMIN COMMENT
========================================================= */

.comment-box {

    max-width: 240px;

    background: #f8fafc;

    border: 1px solid #eef2f7;

    border-radius: 8px;

    padding: 9px 11px;

    color: #64748b;

    font-size: 11px;

    line-height: 1.5;
}

.no-comment {

    color: #94a3b8;

    font-style: italic;

    font-size: 11px;
}


/* =========================================================
   EMPTY STATE
========================================================= */

.empty-state {

    text-align: center;

    padding: 70px 20px;
}

.empty-icon {

    width: 68px;
    height: 68px;

    margin: 0 auto 15px;

    border-radius: 18px;

    background: #eff6ff;

    color: #2563eb;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 28px;
}

.empty-state h4 {

    color: #334155;

    font-size: 17px;

    margin-bottom: 6px;
}

.empty-state p {

    color: #94a3b8;

    font-size: 12px;

    margin-bottom: 18px;
}


/* =========================================================
   EMPTY BUTTON
========================================================= */

.empty-btn {

    display: inline-flex;

    align-items: center;

    justify-content: center;

    text-decoration: none;

    background: #2563eb;

    color: white;

    padding: 10px 17px;

    border-radius: 9px;

    font-size: 12px;

    font-weight: 600;
}


/* =========================================================
   RESPONSIVE
========================================================= */

@media (max-width: 1000px) {

    .summary-grid {

        grid-template-columns:
            repeat(2, 1fr);
    }

    .toolbar {

        flex-direction: column;

        align-items: stretch;
    }

    .search-box {

        width: 100%;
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

    .page-header {

        flex-direction: column;

        align-items: stretch;

        gap: 15px;
    }

    .apply-btn {

        justify-content: center;
    }

    .summary-grid {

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
       class="nav-link">

        <span class="nav-icon">⌂</span>

        Dashboard

    </a>


    <a href="apply-leave.jsp"
       class="nav-link">

        <span class="nav-icon">＋</span>

        Apply Leave

    </a>


    <a href="my-leaves.jsp"
       class="nav-link active">

        <span class="nav-icon">▤</span>

        My Leave Requests

    </a>


    <div class="nav-title">
        My Account
    </div>


    <a href="profile.jsp"
       class="nav-link">

        <span class="nav-icon">◯</span>

        My Profile

    </a>


    <a href="change-password.jsp"
       class="nav-link">

        <span class="nav-icon">🔒</span>

        Change Password

    </a>


    <a
        href="<%= request.getContextPath() %>/LogoutServlet?role=employee"
        class="nav-link logout-link">

        <span class="nav-icon">⇥</span>

        Logout

    </a>

</div>


<!-- =========================================================
     MAIN
========================================================= -->

<div class="main">


    <!-- =====================================================
         TOPBAR
    ====================================================== -->

    <div class="topbar">

        <div class="page-heading">

            <h2>
                My Leave Requests
            </h2>

            <p>
                Track your leave applications and admin feedback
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

                <%
                    String employeeName =
                        employee.getName();

                    if (employeeName != null
                            && !employeeName.trim().isEmpty()) {

                        out.print(
                            employeeName
                            .substring(0, 1)
                            .toUpperCase()
                        );

                    } else {

                        out.print("E");
                    }
                %>

            </div>

        </div>

    </div>


    <!-- =====================================================
         CONTENT
    ====================================================== -->

    <div class="content">


        <!-- PAGE HEADER -->

        <div class="page-header">

            <div class="page-title">

                <h3>
                    Leave History
                </h3>

                <p>
                    View all your submitted leave requests.
                </p>

            </div>


            <a href="apply-leave.jsp"
               class="apply-btn">

                <span>+</span>

                Apply New Leave

            </a>

        </div>


        <!-- =================================================
             MESSAGE
        ================================================== -->

        <%
            if (msg != null
                    && !msg.trim().isEmpty()) {
        %>

            <div class="alert alert-success">

                ✓ <%= msg %>

            </div>

        <%
            }
        %>


        <!-- =================================================
             CALCULATE COUNTS
        ================================================== -->

        <%
            int total = 0;
            int pending = 0;
            int approved = 0;
            int rejected = 0;

            if (leaves != null) {

                total = leaves.size();

                for (LeaveRequest leave : leaves) {

                    if ("Pending".equalsIgnoreCase(
                            leave.getStatus())) {

                        pending++;

                    } else if ("Approved".equalsIgnoreCase(
                            leave.getStatus())) {

                        approved++;

                    } else if ("Rejected".equalsIgnoreCase(
                            leave.getStatus())) {

                        rejected++;
                    }
                }
            }
        %>


        <!-- =================================================
             SUMMARY
        ================================================== -->

        <div class="summary-grid">


            <div class="summary-card">

                <div class="summary-label">
                    Total Requests
                </div>

                <div class="summary-value">
                    <%= total %>
                </div>

            </div>


            <div class="summary-card">

                <div class="summary-label">
                    Pending
                </div>

                <div class="summary-value">
                    <%= pending %>
                </div>

            </div>


            <div class="summary-card">

                <div class="summary-label">
                    Approved
                </div>

                <div class="summary-value">
                    <%= approved %>
                </div>

            </div>


            <div class="summary-card">

                <div class="summary-label">
                    Rejected
                </div>

                <div class="summary-value">
                    <%= rejected %>
                </div>

            </div>

        </div>


        <!-- =================================================
             TABLE CARD
        ================================================== -->

        <div class="card">


            <!-- TOOLBAR -->

            <div class="toolbar">

                <div class="total-text">

                    Total Requests:

                    <span class="total-number">
                        <%= total %>
                    </span>

                </div>


                <div class="search-box">

                    <input
                        type="text"
                        id="searchInput"
                        placeholder="Search leave request..."
                        onkeyup="searchLeaves()">

                    <span class="search-icon">
                        🔍
                    </span>

                </div>

            </div>


            <!-- TABLE -->

            <div class="table-wrapper">

                <table id="leaveTable">

                    <thead>

                        <tr>

                            <th>
                                #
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
                                Admin Feedback
                            </th>

                        </tr>

                    </thead>


                    <tbody>

                    <%
                        if (leaves != null
                                && !leaves.isEmpty()) {

                            int count = 1;

                            for (LeaveRequest leave : leaves) {

                                String status =
                                    leave.getStatus();

                                String statusClass =
                                    "status-pending";

                                if ("Approved".equalsIgnoreCase(
                                        status)) {

                                    statusClass =
                                        "status-approved";

                                } else if ("Rejected".equalsIgnoreCase(
                                        status)) {

                                    statusClass =
                                        "status-rejected";
                                }

                                String reason =
                                    leave.getReason();

                                if (reason == null) {
                                    reason = "";
                                }

                                String comment =
                                    leave.getAdminComment();
                    %>

                        <tr>


                            <!-- NUMBER -->

                            <td>
                                <%= count++ %>
                            </td>


                            <!-- LEAVE TYPE -->

                            <td>

                                <span class="leave-type">
                                    <%= leave.getLeaveType() %>
                                </span>

                            </td>


                            <!-- FROM -->

                            <td>

                                <span class="date-text">
                                    <%= leave.getFromDate() %>
                                </span>

                            </td>


                            <!-- TO -->

                            <td>

                                <span class="date-text">
                                    <%= leave.getToDate() %>
                                </span>

                            </td>


                            <!-- REASON -->

                            <td>

                                <div class="reason-cell"
                                     title="<%= reason %>">

                                    <%= reason %>

                                </div>

                            </td>


                            <!-- STATUS -->

                            <td>

                                <span class="status <%= statusClass %>">

                                    <%= status %>

                                </span>

                            </td>


                            <!-- ADMIN COMMENT -->

                            <td>

                                <%
                                    if (comment != null
                                            && !comment.trim().isEmpty()) {
                                %>

                                    <div class="comment-box">

                                        <%= comment %>

                                    </div>

                                <%
                                    } else {
                                %>

                                    <div class="no-comment">
                                        No feedback yet
                                    </div>

                                <%
                                    }
                                %>

                            </td>


                        </tr>

                    <%
                            }

                        } else {
                    %>

                        <tr>

                            <td colspan="7">

                                <div class="empty-state">

                                    <div class="empty-icon">
                                        ▤
                                    </div>

                                    <h4>
                                        No Leave Requests
                                    </h4>

                                    <p>
                                        You haven't submitted
                                        any leave requests yet.
                                    </p>

                                    <a
                                        href="apply-leave.jsp"
                                        class="empty-btn">

                                        Apply for Leave

                                    </a>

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


<!-- =========================================================
     JAVASCRIPT
========================================================= -->

<script>

function searchLeaves() {

    const input =
        document.getElementById(
            "searchInput"
        );

    const filter =
        input.value.toLowerCase();

    const table =
        document.getElementById(
            "leaveTable"
        );

    const rows =
        table
        .getElementsByTagName("tbody")[0]
        .getElementsByTagName("tr");


    for (let i = 0; i < rows.length; i++) {

        const text =
            rows[i].textContent
            || rows[i].innerText;


        if (
            text
            .toLowerCase()
            .indexOf(filter) > -1
        ) {

            rows[i].style.display = "";

        } else {

            rows[i].style.display = "none";
        }
    }
}

</script>

</body>

</html>