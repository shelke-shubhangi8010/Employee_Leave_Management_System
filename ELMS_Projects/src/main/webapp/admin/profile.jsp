<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="model.Admin" %>

<%
    Admin admin =
        (Admin) session.getAttribute("admin");

    if (admin == null) {

        response.sendRedirect(
            request.getContextPath()
            + "/admin-login.jsp"
        );

        return;
    }

    String initial = "A";

    if (admin.getName() != null
            && !admin.getName().trim().isEmpty()) {

        initial =
            admin.getName()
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

<title>Admin Profile | ELMS</title>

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

/* ================= PROFILE ================= */

.profile-card {
    max-width: 850px;
    margin: 0 auto;

    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 18px;

    overflow: hidden;

    box-shadow:
        0 10px 30px rgba(15,23,42,0.05);
}

.profile-header {
    padding: 30px;

    background:
        linear-gradient(
            135deg,
            #2563eb,
            #1d4ed8
        );

    color: white;

    display: flex;
    align-items: center;

    gap: 20px;
}

.profile-avatar {
    width: 78px;
    height: 78px;

    border-radius: 20px;

    background:
        rgba(255,255,255,0.18);

    display: flex;
    align-items: center;
    justify-content: center;

    font-size: 31px;
    font-weight: 700;
}

.profile-name {
    font-size: 24px;
    font-weight: 700;
}

.profile-email {
    font-size: 12px;
    color: #dbeafe;

    margin-top: 5px;
}

.profile-body {
    padding: 30px;
}

.section-title {
    font-size: 17px;
    font-weight: 700;

    color: #111827;

    margin-bottom: 18px;
}

.details-grid {
    display: grid;

    grid-template-columns:
        repeat(2, 1fr);

    gap: 16px;
}

.detail {
    padding: 16px;

    border: 1px solid #e5e7eb;

    background: #f8fafc;

    border-radius: 11px;
}

.detail-label {
    font-size: 10px;

    color: #94a3b8;

    text-transform: uppercase;

    margin-bottom: 6px;
}

.detail-value {
    font-size: 13px;

    color: #334155;

    font-weight: 600;
}

.security-box {
    margin-top: 25px;

    padding: 16px;

    background: #eff6ff;

    border: 1px solid #bfdbfe;

    border-radius: 11px;
}

.security-title {
    color: #1d4ed8;

    font-size: 12px;

    font-weight: 700;

    margin-bottom: 5px;
}

.security-text {
    color: #475569;

    font-size: 11px;

    line-height: 1.6;
}

/* ================= RESPONSIVE ================= */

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

    .profile-header,
    .profile-body {
        padding: 20px;
    }

    .details-grid {
        grid-template-columns: 1fr;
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
       class="nav-link active">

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


<!-- ================= MAIN ================= -->

<div class="main">

    <div class="topbar">

        <div class="page-heading">

            <h2>
                Admin Profile
            </h2>

            <p>
                View administrator account information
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
                <%= initial %>
            </div>

        </div>

    </div>


    <div class="content">

        <div class="profile-card">


            <div class="profile-header">

                <div class="profile-avatar">
                    <%= initial %>
                </div>

                <div>

                    <div class="profile-name">
                        <%= admin.getName() %>
                    </div>

                    <div class="profile-email">
                        <%= admin.getEmail() %>
                    </div>

                </div>

            </div>


            <div class="profile-body">

                <div class="section-title">
                    Administrator Information
                </div>


                <div class="details-grid">


                    <div class="detail">

                        <div class="detail-label">
                            Admin ID
                        </div>

                        <div class="detail-value">
                            #<%= admin.getAdminId() %>
                        </div>

                    </div>


                    <div class="detail">

                        <div class="detail-label">
                            Name
                        </div>

                        <div class="detail-value">
                            <%= admin.getName() %>
                        </div>

                    </div>


                    <div class="detail">

                        <div class="detail-label">
                            Email
                        </div>

                        <div class="detail-value">
                            <%= admin.getEmail() %>
                        </div>

                    </div>


                    <div class="detail">

                        <div class="detail-label">
                            Role
                        </div>

                        <div class="detail-value">
                            System Administrator
                        </div>

                    </div>

                </div>


                <div class="security-box">

                    <div class="security-title">
                        Account Security
                    </div>

                    <div class="security-text">

                        Your administrator account is protected
                        through session-based authentication.
                        Always use Logout after completing your work.

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

</body>

</html>