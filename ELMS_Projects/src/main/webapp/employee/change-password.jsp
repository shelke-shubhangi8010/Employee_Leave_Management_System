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

    String msg =
        request.getParameter("msg");

    String success =
        request.getParameter("success");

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

<title>Change Password | ELMS</title>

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
    align-items: center;

    justify-content: space-between;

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
    max-width: 650px;
    margin: 0 auto 20px;

    padding: 13px 16px;

    border-radius: 10px;

    font-size: 13px;

    text-align: center;
}

.alert-error {
    background: #fee2e2;
    color: #991b1b;
    border: 1px solid #fecaca;
}

.alert-success {
    background: #dcfce7;
    color: #166534;
    border: 1px solid #bbf7d0;
}

/* ================= CARD ================= */

.password-card {
    max-width: 650px;

    margin: 0 auto;

    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 18px;

    overflow: hidden;

    box-shadow:
        0 10px 30px rgba(15,23,42,0.05);
}

/* ================= HEADER ================= */

.password-header {

    padding: 28px;

    display: flex;
    align-items: center;

    gap: 16px;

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

    font-size: 23px;
}

.header-title {

    font-size: 19px;

    font-weight: 700;

    color: #111827;
}

.header-subtitle {

    margin-top: 4px;

    font-size: 11px;

    color: #64748b;
}

/* ================= FORM ================= */

.password-body {
    padding: 30px;
}

.form-group {
    margin-bottom: 20px;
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

.input-wrapper {
    position: relative;
}

.form-control {

    width: 100%;

    height: 50px;

    border: 1px solid #dbe2ea;

    border-radius: 10px;

    background: #f8fafc;

    padding: 0 70px 0 15px;

    outline: none;

    font-size: 14px;

    color: #1e293b;
}

.form-control:focus {

    border-color: #2563eb;

    background: white;

    box-shadow:
        0 0 0 4px rgba(37,99,235,0.10);
}

.toggle-btn {

    position: absolute;

    right: 14px;

    top: 50%;

    transform: translateY(-50%);

    border: none;

    background: transparent;

    color: #2563eb;

    font-size: 12px;

    font-weight: 600;

    cursor: pointer;
}

.help-text {

    margin-top: 6px;

    color: #94a3b8;

    font-size: 11px;
}

/* ================= PASSWORD RULES ================= */

.rules {

    background: #f8fafc;

    border: 1px solid #eef2f7;

    border-radius: 11px;

    padding: 15px;

    margin-top: 10px;
}

.rules-title {

    color: #334155;

    font-size: 11px;

    font-weight: 700;

    margin-bottom: 8px;
}

.rule {

    font-size: 11px;

    color: #64748b;

    margin: 5px 0;
}

/* ================= BUTTON ================= */

.form-actions {

    display: flex;

    justify-content: flex-end;

    gap: 12px;

    padding-top: 22px;

    margin-top: 20px;

    border-top: 1px solid #eef2f7;
}

.btn {

    height: 45px;

    min-width: 130px;

    border: none;

    border-radius: 9px;

    cursor: pointer;

    font-size: 13px;

    font-weight: 600;
}

.btn-cancel {

    background: #f1f5f9;

    color: #475569;
}

.btn-primary {

    background:
        linear-gradient(
            135deg,
            #2563eb,
            #1d4ed8
        );

    color: white;
}

.btn-primary:hover {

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

    .password-header,
    .password-body {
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
       class="nav-link">

        <span class="nav-icon">◯</span>
        My Profile

    </a>


    <a href="change-password.jsp"
       class="nav-link active">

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

            <h2>
                Change Password
            </h2>

            <p>
                Keep your employee account secure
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


        <!-- ERROR -->

        <%
            if (msg != null
                    && !msg.trim().isEmpty()) {
        %>

            <div class="alert alert-error">
                ⚠ <%= msg %>
            </div>

        <%
            }
        %>


        <!-- SUCCESS -->

        <%
            if (success != null
                    && !success.trim().isEmpty()) {
        %>

            <div class="alert alert-success">
                ✓ <%= success %>
            </div>

        <%
            }
        %>


        <!-- CARD -->

        <div class="password-card">


            <div class="password-header">

                <div class="header-icon">
                    🔒
                </div>

                <div>

                    <div class="header-title">
                        Change Your Password
                    </div>

                    <div class="header-subtitle">
                        Enter your current password and create a new one.
                    </div>

                </div>

            </div>


            <div class="password-body">


                <form
                    action="<%= request.getContextPath() %>/ChangePasswordServlet"
                    method="post"
                    onsubmit="return validatePasswordForm()">


                    <!-- CURRENT PASSWORD -->

                    <div class="form-group">

                        <label class="form-label">

                            Current Password

                            <span class="required">
                                *
                            </span>

                        </label>


                        <div class="input-wrapper">

                            <input
                                type="password"
                                name="currentPassword"
                                id="currentPassword"
                                class="form-control"
                                placeholder="Enter current password"
                                required>


                            <button
                                type="button"
                                class="toggle-btn"
                                onclick="togglePassword(
                                    'currentPassword',
                                    this
                                )">

                                Show

                            </button>

                        </div>

                    </div>


                    <!-- NEW PASSWORD -->

                    <div class="form-group">

                        <label class="form-label">

                            New Password

                            <span class="required">
                                *
                            </span>

                        </label>


                        <div class="input-wrapper">

                            <input
                                type="password"
                                name="newPassword"
                                id="newPassword"
                                class="form-control"
                                placeholder="Enter new password"
                                minlength="6"
                                required>


                            <button
                                type="button"
                                class="toggle-btn"
                                onclick="togglePassword(
                                    'newPassword',
                                    this
                                )">

                                Show

                            </button>

                        </div>

                        <div class="help-text">
                            Minimum 6 characters required.
                        </div>

                    </div>


                    <!-- CONFIRM PASSWORD -->

                    <div class="form-group">

                        <label class="form-label">

                            Confirm New Password

                            <span class="required">
                                *
                            </span>

                        </label>


                        <div class="input-wrapper">

                            <input
                                type="password"
                                name="confirmPassword"
                                id="confirmPassword"
                                class="form-control"
                                placeholder="Confirm new password"
                                minlength="6"
                                required>


                            <button
                                type="button"
                                class="toggle-btn"
                                onclick="togglePassword(
                                    'confirmPassword',
                                    this
                                )">

                                Show

                            </button>

                        </div>

                    </div>


                    <!-- RULES -->

                    <div class="rules">

                        <div class="rules-title">
                            Password Guidelines
                        </div>

                        <div class="rule">
                            ✓ Minimum 6 characters
                        </div>

                        <div class="rule">
                            ✓ New password must differ from current password
                        </div>

                        <div class="rule">
                            ✓ Confirm password must match new password
                        </div>

                    </div>


                    <!-- ACTION -->

                    <div class="form-actions">

                        <a
                            href="employee-dashboard.jsp"
                            class="btn btn-cancel"
                            style="display:flex;
                                   align-items:center;
                                   justify-content:center;
                                   text-decoration:none;">

                            Cancel

                        </a>


                        <button
                            type="submit"
                            class="btn btn-primary">

                            Change Password

                        </button>

                    </div>


                </form>

            </div>

        </div>

    </div>

</div>


<script>

function togglePassword(id, button) {

    const input =
        document.getElementById(id);

    if (input.type === "password") {

        input.type = "text";

        button.innerText = "Hide";

    } else {

        input.type = "password";

        button.innerText = "Show";
    }
}


function validatePasswordForm() {

    const currentPassword =
        document.getElementById(
            "currentPassword"
        ).value;

    const newPassword =
        document.getElementById(
            "newPassword"
        ).value;

    const confirmPassword =
        document.getElementById(
            "confirmPassword"
        ).value;


    if (currentPassword === "") {

        alert(
            "Please enter your current password."
        );

        return false;
    }


    if (newPassword.length < 6) {

        alert(
            "New password must contain at least 6 characters."
        );

        return false;
    }


    if (newPassword !== confirmPassword) {

        alert(
            "New password and confirm password do not match."
        );

        return false;
    }


    if (currentPassword === newPassword) {

        alert(
            "New password must be different from current password."
        );

        return false;
    }


    return true;
}

</script>

</body>

</html>