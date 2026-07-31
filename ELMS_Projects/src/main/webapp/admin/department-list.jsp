<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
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
    // Get Departments
    // ============================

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

<title>Departments | ELMS</title>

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

/* ================= SIDEBAR ================= */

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

/* ================= MAIN ================= */

.main {
    margin-left: 250px;
    min-height: 100vh;
}

/* ================= TOPBAR ================= */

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

/* ================= CONTENT ================= */

.content {
    padding: 30px;
}

/* ================= HEADER ================= */

.page-header {
    display: flex;

    justify-content: space-between;
    align-items: center;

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

/* ================= ADD BUTTON ================= */

.add-btn {
    background: linear-gradient(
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

    transition: 0.3s;

    display: inline-flex;

    align-items: center;

    gap: 7px;
}

.add-btn:hover {
    transform: translateY(-1px);

    box-shadow:
        0 8px 20px rgba(37,99,235,0.25);
}

/* ================= CARD ================= */

.card {
    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 16px;

    overflow: hidden;

    box-shadow:
        0 8px 25px rgba(15,23,42,0.04);
}

/* ================= TOOLBAR ================= */

.toolbar {
    padding: 18px 20px;

    display: flex;

    justify-content: space-between;

    align-items: center;

    gap: 15px;

    border-bottom: 1px solid #eef2f7;
}

.total-text {
    font-size: 13px;
    color: #64748b;
}

.total-number {
    color: #111827;
    font-weight: 700;
}

.search-box {
    position: relative;

    width: 280px;
}

.search-box input {
    width: 100%;

    height: 42px;

    padding: 0 40px 0 14px;

    border: 1px solid #dbe2ea;

    border-radius: 9px;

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

    font-size: 14px;
}

/* ================= TABLE ================= */

.table-wrapper {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
}

thead {
    background: #f8fafc;
}

th {
    padding: 14px 18px;

    text-align: left;

    color: #64748b;

    font-size: 12px;

    font-weight: 600;

    white-space: nowrap;
}

td {
    padding: 16px 18px;

    border-top: 1px solid #eef2f7;

    font-size: 13px;

    color: #334155;
}

tbody tr {
    transition: 0.2s;
}

tbody tr:hover {
    background: #f8fafc;
}

.dept-id {
    color: #64748b;

    font-weight: 600;
}

.dept-name {
    color: #111827;

    font-weight: 600;
}

.status-badge {
    display: inline-block;

    padding: 5px 10px;

    border-radius: 20px;

    font-size: 10px;

    font-weight: 700;

    background: #dcfce7;

    color: #166534;
}

/* ================= ACTION BUTTONS ================= */

.action-group {
    display: flex;
    gap: 7px;
}

.action-btn {
    width: 34px;
    height: 34px;

    display: inline-flex;

    justify-content: center;
    align-items: center;

    border-radius: 8px;

    text-decoration: none;

    font-size: 13px;

    transition: 0.2s;
}

.edit-btn {
    background: #eff6ff;
    color: #2563eb;
}

.edit-btn:hover {
    background: #dbeafe;
}

.delete-btn {
    background: #fef2f2;
    color: #dc2626;
}

.delete-btn:hover {
    background: #fee2e2;
}

/* ================= EMPTY STATE ================= */

.empty-state {
    text-align: center;

    padding: 65px 20px;
}

.empty-icon {
    width: 65px;
    height: 65px;

    margin: 0 auto 15px;

    background: #eff6ff;

    color: #2563eb;

    border-radius: 18px;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 28px;
}

.empty-state h4 {
    font-size: 16px;
    color: #334155;
    margin-bottom: 6px;
}

.empty-state p {
    font-size: 12px;
    color: #94a3b8;
}

/* ================= ALERT ================= */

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

/* ================= RESPONSIVE ================= */

@media (max-width: 900px) {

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

    .page-header {
        flex-direction: column;

        align-items: stretch;

        gap: 15px;
    }

    .add-btn {
        justify-content: center;
    }
}

</style>

</head>

<body>

<!-- ================= SIDEBAR ================= -->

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


<!-- ================= MAIN ================= -->

<div class="main">


    <!-- TOPBAR -->

    <div class="topbar">

        <div class="page-heading">

            <h2>Departments</h2>

            <p>
                Manage organization departments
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


    <!-- ================= CONTENT ================= -->

    <div class="content">


        <!-- Page Header -->

        <div class="page-header">

            <div>

                <h3>
                    Department Management
                </h3>

                <p>
                    Add, update and manage all departments.
                </p>

            </div>


            <a href="add-department.jsp"
               class="add-btn">

                <span>+</span>

                Add Department

            </a>

        </div>


        <!-- ================= MESSAGE ================= -->

        <%
            if (msg != null
                    && !msg.trim().isEmpty()) {

                String lowerMsg =
                    msg.toLowerCase();

                boolean success =
                    lowerMsg.contains("successfully")
                    || lowerMsg.contains("added")
                    || lowerMsg.contains("updated")
                    || lowerMsg.contains("deleted");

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


        <!-- ================= TABLE CARD ================= -->

        <div class="card">


            <!-- Toolbar -->

            <div class="toolbar">

                <div class="total-text">

                    Total Departments:

                    <span class="total-number">
                        <%= departments.size() %>
                    </span>

                </div>


                <div class="search-box">

                    <input
                        type="text"
                        id="searchInput"
                        placeholder="Search department..."
                        onkeyup="searchDepartments()">

                    <span class="search-icon">
                        🔍
                    </span>

                </div>

            </div>


            <!-- Table -->

            <div class="table-wrapper">

                <table id="departmentTable">

                    <thead>

                        <tr>

                            <th>
                                #
                            </th>

                            <th>
                                Department Name
                            </th>

                            <th>
                                Status
                            </th>

                            <th>
                                Actions
                            </th>

                        </tr>

                    </thead>


                    <tbody>

                    <%
                        if (departments != null
                                && !departments.isEmpty()) {

                            int count = 1;

                            for (Department dept : departments) {
                    %>

                        <tr>

                            <td class="dept-id">
                                <%= count++ %>
                            </td>


                            <td class="dept-name">
                                <%= dept.getDeptName() %>
                            </td>


                            <td>

                                <span class="status-badge">
                                    Active
                                </span>

                            </td>


                            <td>

                                <div class="action-group">

                                    <!-- EDIT -->

                                    <a
                                        href="edit-department.jsp?id=<%= dept.getDeptId() %>"
                                        class="action-btn edit-btn"
                                        title="Edit Department">

                                        ✎

                                    </a>


                                    <!-- DELETE -->

                                    <a
                                        href="<%= request.getContextPath() %>/DepartmentServlet?action=delete&id=<%= dept.getDeptId() %>"
                                        class="action-btn delete-btn"
                                        title="Delete Department"
                                        onclick="return confirmDelete('<%= dept.getDeptName() %>');">

                                        ×

                                    </a>

                                </div>

                            </td>

                        </tr>

                    <%
                            }

                        } else {
                    %>

                        <tr>

                            <td colspan="4">

                                <div class="empty-state">

                                    <div class="empty-icon">
                                        ▦
                                    </div>

                                    <h4>
                                        No Departments Found
                                    </h4>

                                    <p>
                                        Start by adding your first department.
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


<!-- ================= JAVASCRIPT ================= -->

<script>

function searchDepartments() {

    const input =
        document.getElementById("searchInput");

    const filter =
        input.value.toLowerCase();

    const table =
        document.getElementById("departmentTable");

    const rows =
        table.getElementsByTagName("tbody")[0]
             .getElementsByTagName("tr");

    for (let i = 0; i < rows.length; i++) {

        const departmentCell =
            rows[i].getElementsByTagName("td")[1];

        if (!departmentCell) {
            continue;
        }

        const text =
            departmentCell.textContent
            || departmentCell.innerText;

        if (text.toLowerCase().indexOf(filter) > -1) {

            rows[i].style.display = "";

        } else {

            rows[i].style.display = "none";
        }
    }
}


function confirmDelete(departmentName) {

    return confirm(
        "Are you sure you want to delete '" +
        departmentName +
        "' department?"
    );
}

</script>

</body>

</html>