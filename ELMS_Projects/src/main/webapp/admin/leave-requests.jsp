<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="dao.LeaveDAO" %>
<%@ page import="dao.EmployeeDAO" %>
<%@ page import="model.LeaveRequest" %>
<%@ page import="model.Employee" %>
<%@ page import="model.Admin" %>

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
    // GET LEAVES
    // =========================================================

    LeaveDAO leaveDAO =
        new LeaveDAO();

    EmployeeDAO employeeDAO =
        new EmployeeDAO();

    ArrayList<LeaveRequest> leaves =
        leaveDAO.getAllLeaves();


    String msg =
        request.getParameter("msg");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Leave Requests | ELMS</title>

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

    color: white;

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

    margin-top: 4px;

    font-size: 12px;

    color: #64748b;
}


/* =========================================================
   ALERTS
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

    border:
        1px solid #bbf7d0;
}

.alert-error {

    background: #fee2e2;

    color: #991b1b;

    border:
        1px solid #fecaca;
}


/* =========================================================
   SUMMARY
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

    border:
        1px solid #e5e7eb;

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

    border:
        1px solid #e5e7eb;

    border-radius: 16px;

    overflow: hidden;

    box-shadow:
        0 8px 25px rgba(15,23,42,0.04);
}


.toolbar {

    padding: 18px 20px;

    display: flex;

    justify-content: space-between;

    align-items: center;

    gap: 15px;

    border-bottom:
        1px solid #eef2f7;
}

.search-box {

    position: relative;

    width: 300px;
}

.search-box input {

    width: 100%;

    height: 42px;

    border:
        1px solid #dbe2ea;

    border-radius: 9px;

    padding:
        0 40px 0 14px;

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

    transform:
        translateY(-50%);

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

    min-width: 1250px;

    border-collapse:
        collapse;
}

thead {

    background: #f8fafc;
}

th {

    padding: 14px 15px;

    text-align: left;

    color: #64748b;

    font-size: 11px;

    font-weight: 600;

    white-space: nowrap;
}

td {

    padding: 15px;

    border-top:
        1px solid #eef2f7;

    vertical-align: top;

    font-size: 12px;

    color: #334155;
}

tbody tr {

    transition: 0.2s;
}

tbody tr:hover {

    background: #f8fafc;
}


/* =========================================================
   EMPLOYEE
========================================================= */

.employee-info {

    display: flex;

    align-items: center;

    gap: 9px;
}

.employee-avatar {

    width: 36px;
    height: 36px;

    border-radius: 10px;

    background: #dbeafe;

    color: #1d4ed8;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 12px;

    font-weight: 700;
}

.employee-name {

    color: #111827;

    font-size: 12px;

    font-weight: 600;
}

.employee-code {

    margin-top: 2px;

    color: #94a3b8;

    font-size: 10px;
}


/* =========================================================
   LEAVE TYPE
========================================================= */

.leave-type {

    color: #111827;

    font-weight: 600;
}


/* =========================================================
   DATE
========================================================= */

.date {

    color: #475569;

    white-space: nowrap;
}


/* =========================================================
   REASON
========================================================= */

.reason {

    max-width: 190px;

    color: #64748b;

    line-height: 1.5;
}


/* =========================================================
   STATUS
========================================================= */

.status {

    display: inline-block;

    padding: 6px 10px;

    border-radius: 20px;

    font-size: 10px;

    font-weight: 700;

    white-space: nowrap;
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
   COMMENT
========================================================= */

.comment-form {

    width: 220px;
}

.comment-form textarea {

    width: 100%;

    min-height: 75px;

    resize: vertical;

    border:
        1px solid #dbe2ea;

    border-radius: 8px;

    padding: 9px;

    font-family:
        "Segoe UI", Arial, sans-serif;

    font-size: 11px;

    outline: none;

    background: #f8fafc;
}

.comment-form textarea:focus {

    border-color: #2563eb;

    background: white;

    box-shadow:
        0 0 0 3px rgba(37,99,235,0.08);
}


/* =========================================================
   ACTION BUTTONS
========================================================= */

.action-row {

    display: flex;

    gap: 7px;

    margin-top: 8px;
}

.action-btn {

    border: none;

    border-radius: 7px;

    padding: 7px 11px;

    font-size: 10px;

    font-weight: 700;

    cursor: pointer;

    transition: 0.2s;
}

.approve-btn {

    background: #dcfce7;

    color: #166534;
}

.approve-btn:hover {

    background: #bbf7d0;
}

.reject-btn {

    background: #fee2e2;

    color: #991b1b;
}

.reject-btn:hover {

    background: #fecaca;
}


/* =========================================================
   PROCESSED COMMENT
========================================================= */

.processed-comment {

    max-width: 220px;

    padding: 9px 11px;

    background: #f8fafc;

    border:
        1px solid #eef2f7;

    border-radius: 8px;

    color: #64748b;

    font-size: 11px;

    line-height: 1.5;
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
       class="nav-link active">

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
                Leave Requests
            </h2>

            <p>
                Review and manage employee leave applications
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


    <!-- =====================================================
         CONTENT
    ====================================================== -->

    <div class="content">


        <div class="page-header">

            <h3>
                Leave Application Review
            </h3>

            <p>
                Review pending requests and provide your decision.
            </p>

        </div>


        <!-- =================================================
             MESSAGE
        ================================================== -->

        <%
            if (msg != null
                    && !msg.trim().isEmpty()) {

                String lowerMsg =
                    msg.toLowerCase();

                boolean success =
                    lowerMsg.contains("successfully");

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
             COUNTS
        ================================================== -->

        <%
            int total = 0;
            int pending = 0;
            int approved = 0;
            int rejected = 0;

            if (leaves != null) {

                total = leaves.size();

                for (LeaveRequest leave : leaves) {

                    String status =
                        leave.getStatus();

                    if ("Pending".equalsIgnoreCase(status)) {

                        pending++;

                    } else if ("Approved".equalsIgnoreCase(status)) {

                        approved++;

                    } else if ("Rejected".equalsIgnoreCase(status)) {

                        rejected++;
                    }
                }
            }
        %>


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
             TABLE
        ================================================== -->

        <div class="card">


            <!-- TOOLBAR -->

            <div class="toolbar">

                <div>

                    <span style="font-size:13px;
                                 color:#64748b;">

                        All Leave Requests

                    </span>

                    <strong style="font-size:13px;
                                   color:#111827;
                                   margin-left:5px;">

                        <%= total %>

                    </strong>

                </div>


                <div class="search-box">

                    <input
                        type="text"
                        id="searchInput"
                        placeholder="Search employee or leave..."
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
                                Reason
                            </th>

                            <th>
                                Status
                            </th>

                            <th>
                                Admin Action
                            </th>

                        </tr>

                    </thead>


                    <tbody>

                    <%
                        if (leaves != null
                                && !leaves.isEmpty()) {

                            int count = 1;

                            for (LeaveRequest leave : leaves) {

                                Employee emp =
                                    employeeDAO.getEmployeeByCode(
                                        leave.getEmployeeCode()
                                    );


                                String employeeName =
                                    leave.getEmployeeCode();

                                String initial = "E";


                                if (emp != null) {

                                    employeeName =
                                        emp.getName();

                                    if (employeeName != null
                                            && !employeeName.trim().isEmpty()) {

                                        initial =
                                            employeeName
                                            .substring(0, 1)
                                            .toUpperCase();
                                    }
                                }


                                String status =
                                    leave.getStatus();


                                String statusClass =
                                    "pending";


                                if ("Approved".equalsIgnoreCase(status)) {

                                    statusClass =
                                        "approved";

                                } else if ("Rejected".equalsIgnoreCase(status)) {

                                    statusClass =
                                        "rejected";
                                }

                    %>

                        <tr>

                            <!-- NUMBER -->

                            <td>
                                <%= count++ %>
                            </td>


                            <!-- EMPLOYEE -->

                            <td>

                                <div class="employee-info">

                                    <div class="employee-avatar">
                                        <%= initial %>
                                    </div>

                                    <div>

                                        <div class="employee-name">
                                            <%= employeeName %>
                                        </div>

                                        <div class="employee-code">
                                            <%= leave.getEmployeeCode() %>
                                        </div>

                                    </div>

                                </div>

                            </td>


                            <!-- LEAVE TYPE -->

                            <td>

                                <div class="leave-type">
                                    <%= leave.getLeaveType() %>
                                </div>

                            </td>


                            <!-- FROM -->

                            <td>

                                <div class="date">
                                    <%= leave.getFromDate() %>
                                </div>

                            </td>


                            <!-- TO -->

                            <td>

                                <div class="date">
                                    <%= leave.getToDate() %>
                                </div>

                            </td>


                            <!-- REASON -->

                            <td>

                                <div class="reason">
                                    <%= leave.getReason() %>
                                </div>

                            </td>


                            <!-- STATUS -->

                            <td>

                                <span class="status <%= statusClass %>">

                                    <%= status %>

                                </span>

                            </td>


                            <!-- ACTION -->

                            <td>

                            <%
                                if ("Pending".equalsIgnoreCase(status)) {
                            %>

                                <form
                                    action="<%= request.getContextPath() %>/LeaveApprovalServlet"
                                    method="post"
                                    class="comment-form"
                                    onsubmit="return validateAction(this)">

                                    <input
                                        type="hidden"
                                        name="leaveId"
                                        value="<%= leave.getLeaveId() %>">


                                    <textarea
                                        name="adminComment"
                                        maxlength="500"
                                        placeholder="Enter admin comment..."
                                        required></textarea>


                                    <div class="action-row">


                                        <button
                                            type="submit"
                                            name="action"
                                            value="approve"
                                            class="action-btn approve-btn">

                                            Approve

                                        </button>


                                        <button
                                            type="submit"
                                            name="action"
                                            value="reject"
                                            class="action-btn reject-btn">

                                            Reject

                                        </button>

                                    </div>

                                </form>

                            <%
                                } else {
                            %>

                                <%
                                    String comment =
                                        leave.getAdminComment();

                                    if (comment != null
                                            && !comment.trim().isEmpty()) {
                                %>

                                    <div class="processed-comment">

                                        <strong>
                                            Feedback:
                                        </strong>

                                        <br>

                                        <%= comment %>

                                    </div>

                                <%
                                    } else {
                                %>

                                    <div class="processed-comment">
                                        No comment added.
                                    </div>

                                <%
                                    }
                                %>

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

                            <td colspan="8">

                                <div class="empty-state">

                                    <div class="empty-icon">
                                        ▤
                                    </div>

                                    <h4>
                                        No Leave Requests
                                    </h4>

                                    <p>
                                        No employee leave requests
                                        are available at the moment.
                                    </p>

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


function validateAction(form) {

    const comment =
        form
        .querySelector(
            "textarea[name='adminComment']"
        )
        .value
        .trim();


    if (comment.length < 3) {

        alert(
            "Please enter an admin comment."
        );

        return false;
    }


    const clickedButton =
        document.activeElement;


    if (
        clickedButton
        && clickedButton.value === "approve"
    ) {

        return confirm(
            "Are you sure you want to approve this leave request?"
        );
    }


    if (
        clickedButton
        && clickedButton.value === "reject"
    ) {

        return confirm(
            "Are you sure you want to reject this leave request?"
        );
    }


    return true;
}

</script>

</body>

</html>