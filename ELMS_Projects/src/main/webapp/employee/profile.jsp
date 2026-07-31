<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="model.Employee" %>

<%
    Employee employee =
        (Employee) session.getAttribute("employee");

    if (employee == null) {

        response.sendRedirect(
            request.getContextPath()
            + "/employee-login.jsp"
        );

        return;
    }

    String msg = request.getParameter("msg");

    String initial = "E";

    if (employee.getName() != null
            && !employee.getName().trim().isEmpty()) {

        initial =
            employee.getName()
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

<title>My Profile | ELMS</title>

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

/* ================= CONTENT ================= */

.content {
    padding: 30px;
}

/* ================= ALERT ================= */

.alert {
    max-width: 900px;

    margin: 0 auto 20px;

    padding: 13px 16px;

    border-radius: 10px;

    font-size: 13px;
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

/* ================= PROFILE HEADER ================= */

.profile-card {
    max-width: 900px;

    margin: 0 auto;

    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 18px;

    overflow: hidden;

    box-shadow:
        0 10px 30px rgba(15,23,42,0.05);
}

.profile-header {
    background:
        linear-gradient(
            135deg,
            #2563eb,
            #1d4ed8
        );

    padding: 30px;

    color: white;

    display: flex;
    align-items: center;

    gap: 20px;
}

.profile-avatar {
    width: 75px;
    height: 75px;

    border-radius: 20px;

    background: rgba(255,255,255,0.18);

    display: flex;
    align-items: center;
    justify-content: center;

    font-size: 30px;

    font-weight: 700;
}

.profile-name {
    font-size: 23px;
    font-weight: 700;
}

.profile-email {
    font-size: 12px;
    color: #dbeafe;
    margin-top: 5px;
}

/* ================= BODY ================= */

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

    margin-bottom: 30px;
}

.detail {
    padding: 15px;

    border: 1px solid #e5e7eb;

    background: #f8fafc;

    border-radius: 11px;
}

.detail-label {
    font-size: 10px;

    text-transform: uppercase;

    color: #94a3b8;

    margin-bottom: 6px;
}

.detail-value {
    font-size: 13px;

    font-weight: 600;

    color: #334155;
}

/* ================= FORM ================= */

.update-section {
    border-top: 1px solid #eef2f7;

    padding-top: 25px;
}

.form-label {
    display: block;

    font-size: 13px;

    font-weight: 600;

    color: #374151;

    margin-bottom: 8px;
}

.form-control {
    width: 100%;

    max-width: 500px;

    height: 48px;

    border: 1px solid #dbe2ea;

    border-radius: 10px;

    padding: 0 14px;

    background: #f8fafc;

    outline: none;

    font-size: 14px;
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

.btn {
    margin-top: 20px;

    height: 45px;

    min-width: 140px;

    border: none;

    border-radius: 9px;

    background:
        linear-gradient(
            135deg,
            #2563eb,
            #1d4ed8
        );

    color: white;

    font-size: 13px;

    font-weight: 600;

    cursor: pointer;
}

.btn:hover {
    box-shadow:
        0 8px 20px rgba(37,99,235,0.25);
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

    .employee-details {
        display: none;
    }

    .details-grid {
        grid-template-columns: 1fr;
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
}

</style>

</head>

<body>

<!-- ================= SIDEBAR ================= -->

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
       class="nav-link">

        <span class="nav-icon">▤</span>
        My Leave Requests

    </a>

    <div class="nav-title">
        My Account
    </div>

    <a href="profile.jsp"
       class="nav-link active">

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


<!-- ================= MAIN ================= -->

<div class="main">

    <div class="topbar">

        <div class="page-heading">

            <h2>My Profile</h2>

            <p>
                View and manage your employee information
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


    <div class="content">


        <!-- MESSAGE -->

        <%
            if (msg != null
                    && !msg.trim().isEmpty()) {

                boolean success =
                    msg.toLowerCase()
                       .contains("successfully");
        %>

            <div class="alert <%= success
                    ? "alert-success"
                    : "alert-error" %>">

                <%= msg %>

            </div>

        <%
            }
        %>


        <!-- PROFILE CARD -->

        <div class="profile-card">


            <!-- HEADER -->

            <div class="profile-header">

                <div class="profile-avatar">
                    <%= initial %>
                </div>

                <div>

                    <div class="profile-name">
                        <%= employee.getName() %>
                    </div>

                    <div class="profile-email">
                        <%= employee.getEmail() %>
                    </div>

                </div>

            </div>


            <!-- BODY -->

            <div class="profile-body">

                <div class="section-title">
                    Employee Information
                </div>


                <div class="details-grid">


                    <div class="detail">

                        <div class="detail-label">
                            Employee ID
                        </div>

                        <div class="detail-value">
                            #<%= employee.getEmpId() %>
                        </div>

                    </div>


                    <div class="detail">

                        <div class="detail-label">
                            Employee Code
                        </div>

                        <div class="detail-value">
                            <%= employee.getEmployeeCode() %>
                        </div>

                    </div>


                    <div class="detail">

                        <div class="detail-label">
                            Full Name
                        </div>

                        <div class="detail-value">
                            <%= employee.getName() %>
                        </div>

                    </div>


                    <div class="detail">

                        <div class="detail-label">
                            Email
                        </div>

                        <div class="detail-value">
                            <%= employee.getEmail() %>
                        </div>

                    </div>


                    <div class="detail">

                        <div class="detail-label">
                            Designation
                        </div>

                        <div class="detail-value">
                            <%= employee.getDesignation() %>
                        </div>

                    </div>


                    <div class="detail">

                        <div class="detail-label">
                            Joining Date
                        </div>

                        <div class="detail-value">
                            <%= employee.getJoiningDate() %>
                        </div>

                    </div>

                </div>


                <!-- UPDATE PHONE -->

                <div class="update-section">

                    <div class="section-title">
                        Update Contact Information
                    </div>


                    <form
                        action="<%= request.getContextPath() %>/EmployeeProfileServlet"
                        method="post"
                        onsubmit="return validateProfile()">


                        <label class="form-label">
                            Phone Number
                        </label>

                        <input
                            type="tel"
                            name="phone"
                            id="phone"
                            class="form-control"
                            value="<%= employee.getPhone() == null
                                ? ""
                                : employee.getPhone() %>"
                            maxlength="10"
                            inputmode="numeric"
                            required>


                        <div class="help-text">
                            Enter a valid 10-digit mobile number.
                        </div>


                        <button
                            type="submit"
                            class="btn">

                            Update Phone Number

                        </button>

                    </form>

                </div>

            </div>

        </div>

    </div>

</div>


<script>

function validateProfile() {

    const phone =
        document.getElementById("phone")
        .value
        .trim();

    if (!/^[0-9]{10}$/.test(phone)) {

        alert(
            "Phone number must contain exactly 10 digits."
        );

        return false;
    }

    return true;
}

</script>

</body>

</html>