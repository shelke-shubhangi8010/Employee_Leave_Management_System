<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Login | Employee Leave Management System</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", Arial, sans-serif;
}

body {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #0f172a, #1d4ed8, #2563eb);
    overflow: hidden;
}

/* Background Shapes */

body::before,
body::after {
    content: "";
    position: absolute;
    border-radius: 50%;
    filter: blur(2px);
}

body::before {
    width: 350px;
    height: 350px;
    background: rgba(255,255,255,0.08);
    top: -100px;
    left: -80px;
}

body::after {
    width: 450px;
    height: 450px;
    background: rgba(255,255,255,0.06);
    right: -150px;
    bottom: -150px;
}

/* Login Container */

.login-container {
    width: 430px;
    max-width: 92%;
    background: rgba(255,255,255,0.96);
    padding: 38px 35px;
    border-radius: 22px;
    box-shadow: 0 25px 60px rgba(0,0,0,0.30);
    position: relative;
    z-index: 2;
}

/* Logo */

.logo-box {
    width: 72px;
    height: 72px;
    margin: 0 auto 18px;
    border-radius: 18px;
    background: linear-gradient(135deg, #2563eb, #1e40af);
    display: flex;
    justify-content: center;
    align-items: center;
    color: white;
    font-size: 34px;
    font-weight: bold;
    box-shadow: 0 10px 25px rgba(37,99,235,0.35);
}

.login-title {
    text-align: center;
    color: #172033;
    font-size: 27px;
    font-weight: 700;
    margin-bottom: 7px;
}

.login-subtitle {
    text-align: center;
    color: #6b7280;
    font-size: 14px;
    margin-bottom: 28px;
}

/* Form */

.form-group {
    margin-bottom: 20px;
}

.form-label {
    display: block;
    color: #374151;
    font-size: 14px;
    font-weight: 600;
    margin-bottom: 8px;
}

.input-wrapper {
    position: relative;
}

.input-icon {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #64748b;
    font-size: 16px;
}

.form-control {
    width: 100%;
    height: 50px;
    border: 1px solid #dbe2ea;
    border-radius: 11px;
    padding: 0 45px;
    font-size: 14px;
    outline: none;
    background: #f8fafc;
    transition: 0.3s;
}

.form-control:focus {
    border-color: #2563eb;
    background: white;
    box-shadow: 0 0 0 4px rgba(37,99,235,0.10);
}

.password-toggle {
    position: absolute;
    right: 14px;
    top: 50%;
    transform: translateY(-50%);
    cursor: pointer;
    color: #64748b;
    font-size: 14px;
}

/* Options */

.options {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin: 5px 0 22px;
    font-size: 13px;
}

.remember {
    color: #6b7280;
}

.forgot {
    color: #2563eb;
    text-decoration: none;
    font-weight: 600;
}

.forgot:hover {
    text-decoration: underline;
}

/* Button */

.login-btn {
    width: 100%;
    height: 50px;
    border: none;
    border-radius: 11px;
    background: linear-gradient(135deg, #2563eb, #1d4ed8);
    color: white;
    font-size: 15px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s;
}

.login-btn:hover {
    transform: translateY(-1px);
    box-shadow: 0 10px 25px rgba(37,99,235,0.30);
}

/* Message */

.error-message {
    margin-bottom: 17px;
    padding: 11px 14px;
    border-radius: 9px;
    background: #fee2e2;
    color: #b91c1c;
    border: 1px solid #fecaca;
    font-size: 13px;
    text-align: center;
}

.success-message {
    margin-bottom: 17px;
    padding: 11px 14px;
    border-radius: 9px;
    background: #dcfce7;
    color: #15803d;
    border: 1px solid #bbf7d0;
    font-size: 13px;
    text-align: center;
}

/* Footer */

.login-footer {
    text-align: center;
    margin-top: 23px;
    padding-top: 18px;
    border-top: 1px solid #e5e7eb;
    color: #94a3b8;
    font-size: 12px;
}

/* Responsive */

@media (max-width: 500px) {

    .login-container {
        padding: 30px 22px;
    }

    .login-title {
        font-size: 23px;
    }
}

</style>

</head>

<body>

<div class="login-container">

    <div class="logo-box">
        A
    </div>

    <h1 class="login-title">Admin Login</h1>

    <p class="login-subtitle">
        Employee Leave Management System
    </p>

    <%
        String msg = request.getParameter("msg");

        if (msg != null && !msg.trim().isEmpty()) {
    %>

        <div class="error-message">
            <%= msg %>
        </div>

    <%
        }
    %>

    <form action="<%= request.getContextPath() %>/AdminLoginServlet"
          method="post"
          onsubmit="return validateForm()">

        <!-- Email -->

        <div class="form-group">

            <label class="form-label">
                Email Address
            </label>

            <div class="input-wrapper">

                <span class="input-icon">✉</span>

                <input
                    type="email"
                    name="email"
                    id="email"
                    class="form-control"
                    placeholder="Enter admin email"
                    autocomplete="email"
                    required>

            </div>

        </div>


        <!-- Password -->

        <div class="form-group">

            <label class="form-label">
                Password
            </label>

            <div class="input-wrapper">

                <span class="input-icon">🔒</span>

                <input
                    type="password"
                    name="password"
                    id="password"
                    class="form-control"
                    placeholder="Enter password"
                    autocomplete="current-password"
                    required>

                <span
                    class="password-toggle"
                    onclick="togglePassword()"
                    id="toggleIcon">
                    Show
                </span>

            </div>

        </div>


        <!-- Options -->

        <div class="options">

            <label class="remember">
                <input type="checkbox">
                Remember me
            </label>

            <a href="#" class="forgot">
                Forgot Password?
            </a>

        </div>


        <!-- Login Button -->

        <button type="submit" class="login-btn">
            Login to Dashboard
        </button>

    </form>


    <div class="login-footer">

        © 2026 Employee Leave Management System

    </div>

</div>


<script>

function togglePassword() {

    const password =
        document.getElementById("password");

    const icon =
        document.getElementById("toggleIcon");

    if (password.type === "password") {

        password.type = "text";
        icon.innerText = "Hide";

    } else {

        password.type = "password";
        icon.innerText = "Show";

    }
}


function validateForm() {

    const email =
        document.getElementById("email").value.trim();

    const password =
        document.getElementById("password").value.trim();

    if (email === "") {

        alert("Please enter admin email.");

        return false;
    }

    if (password === "") {

        alert("Please enter password.");

        return false;
    }

    return true;
}

</script>

</body>

</html>