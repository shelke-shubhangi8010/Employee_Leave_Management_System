<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Employee Login | ELMS</title>

<style>

/* =====================================================
   GLOBAL
===================================================== */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", Arial, sans-serif;
}

body {

    min-height: 100vh;

    display: flex;

    align-items: center;

    justify-content: center;

    background:
        linear-gradient(
            135deg,
            #0f172a,
            #1e3a8a,
            #2563eb
        );

    overflow: hidden;

    position: relative;
}


/* =====================================================
   BACKGROUND SHAPES
===================================================== */

.shape {

    position: absolute;

    border-radius: 50%;

    background: rgba(255,255,255,0.07);

}

.shape-one {

    width: 350px;
    height: 350px;

    top: -120px;
    left: -100px;

}

.shape-two {

    width: 450px;
    height: 450px;

    right: -180px;
    bottom: -180px;

}

.shape-three {

    width: 150px;
    height: 150px;

    right: 20%;
    top: 10%;

    background: rgba(255,255,255,0.04);

}


/* =====================================================
   LOGIN CARD
===================================================== */

.login-card {

    width: 440px;

    max-width: 92%;

    background: rgba(255,255,255,0.97);

    border-radius: 22px;

    padding: 40px 38px;

    position: relative;

    z-index: 5;

    box-shadow:
        0 25px 70px rgba(0,0,0,0.30);

}


/* =====================================================
   LOGO
===================================================== */

.logo {

    width: 72px;
    height: 72px;

    border-radius: 20px;

    background:
        linear-gradient(
            135deg,
            #2563eb,
            #1d4ed8
        );

    color: white;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 32px;

    font-weight: 700;

    margin: 0 auto 18px;

    box-shadow:
        0 12px 28px rgba(37,99,235,0.35);

}


/* =====================================================
   TITLE
===================================================== */

.title {

    text-align: center;

    font-size: 27px;

    font-weight: 700;

    color: #111827;

    margin-bottom: 6px;

}

.subtitle {

    text-align: center;

    font-size: 13px;

    color: #64748b;

    margin-bottom: 28px;

}


/* =====================================================
   ALERT
===================================================== */

.alert {

    padding: 12px 15px;

    border-radius: 9px;

    margin-bottom: 18px;

    font-size: 13px;

    text-align: center;

}

.alert-error {

    background: #fee2e2;

    color: #991b1b;

    border: 1px solid #fecaca;

}


/* =====================================================
   FORM GROUP
===================================================== */

.form-group {

    margin-bottom: 20px;

}

.form-label {

    display: block;

    color: #374151;

    font-size: 13px;

    font-weight: 600;

    margin-bottom: 8px;

}


/* =====================================================
   INPUT WRAPPER
===================================================== */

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

    border-radius: 10px;

    padding:
        0 45px;

    background: #f8fafc;

    color: #1e293b;

    font-size: 14px;

    outline: none;

    transition: 0.3s;

}

.form-control:focus {

    border-color: #2563eb;

    background: white;

    box-shadow:
        0 0 0 4px rgba(37,99,235,0.10);

}


/* =====================================================
   PASSWORD TOGGLE
===================================================== */

.password-toggle {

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


/* =====================================================
   OPTIONS
===================================================== */

.options {

    display: flex;

    justify-content: space-between;

    align-items: center;

    margin: 5px 0 23px;

    font-size: 12px;

}

.remember {

    color: #64748b;

}

.forgot {

    color: #2563eb;

    text-decoration: none;

    font-weight: 600;

}

.forgot:hover {

    text-decoration: underline;

}


/* =====================================================
   LOGIN BUTTON
===================================================== */

.login-btn {

    width: 100%;

    height: 50px;

    border: none;

    border-radius: 10px;

    background:
        linear-gradient(
            135deg,
            #2563eb,
            #1d4ed8
        );

    color: white;

    font-size: 14px;

    font-weight: 700;

    cursor: pointer;

    transition: 0.3s;

}

.login-btn:hover {

    transform: translateY(-1px);

    box-shadow:
        0 10px 25px rgba(37,99,235,0.28);

}


/* =====================================================
   ADMIN LINK
===================================================== */

.admin-link {

    text-align: center;

    margin-top: 22px;

    padding-top: 18px;

    border-top:
        1px solid #e5e7eb;

    color: #64748b;

    font-size: 12px;

}

.admin-link a {

    color: #2563eb;

    text-decoration: none;

    font-weight: 600;

}

.admin-link a:hover {

    text-decoration: underline;

}


/* =====================================================
   FOOTER
===================================================== */

.footer {

    text-align: center;

    margin-top: 20px;

    color: #94a3b8;

    font-size: 11px;

}


/* =====================================================
   RESPONSIVE
===================================================== */

@media (max-width: 500px) {

    .login-card {

        padding:
            30px 22px;

    }

    .title {

        font-size: 23px;

    }

}

</style>

</head>

<body>


<!-- Background -->

<div class="shape shape-one"></div>

<div class="shape shape-two"></div>

<div class="shape shape-three"></div>


<!-- =====================================================
     LOGIN CARD
===================================================== -->

<div class="login-card">


    <!-- Logo -->

    <div class="logo">
        E
    </div>


    <!-- Title -->

    <h1 class="title">
        Employee Login
    </h1>


    <p class="subtitle">
        Employee Leave Management System
    </p>


    <!-- =================================================
         ERROR MESSAGE
    ================================================== -->

    <%
        String msg = request.getParameter("msg");

        if (msg != null
                && !msg.trim().isEmpty()) {
    %>

        <div class="alert alert-error">

            ⚠ <%= msg %>

        </div>

    <%
        }
    %>


    <!-- =================================================
         LOGIN FORM
    ================================================== -->

    <form
        action="<%= request.getContextPath() %>/EmployeeLoginServlet"
        method="post"
        onsubmit="return validateLoginForm()">


        <!-- Email -->

        <div class="form-group">

            <label class="form-label">
                Email Address
            </label>


            <div class="input-wrapper">

                <span class="input-icon">
                    ✉
                </span>


                <input
                    type="email"
                    name="email"
                    id="email"
                    class="form-control"
                    placeholder="Enter your email"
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

                <span class="input-icon">
                    🔒
                </span>


                <input
                    type="password"
                    name="password"
                    id="password"
                    class="form-control"
                    placeholder="Enter your password"
                    autocomplete="current-password"
                    required>


                <button
                    type="button"
                    class="password-toggle"
                    id="passwordToggle"
                    onclick="togglePassword()">

                    Show

                </button>

            </div>

        </div>


        <!-- Options -->

        <div class="options">


            <label class="remember">

                <input
                    type="checkbox"
                    name="remember">

                Remember me

            </label>


            <a href="#"
               class="forgot">

                Forgot Password?

            </a>

        </div>


        <!-- Login -->

        <button
            type="submit"
            class="login-btn">

            Login to Employee Portal

        </button>


    </form>


    <!-- Admin -->

    <div class="admin-link">

        Are you an administrator?

        <a href="admin-login.jsp">
            Admin Login
        </a>

    </div>


    <!-- Footer -->

    <div class="footer">

        © 2026 Employee Leave Management System

    </div>


</div>


<!-- =====================================================
     JAVASCRIPT
===================================================== -->

<script>

function togglePassword() {

    const password =
        document.getElementById("password");

    const button =
        document.getElementById("passwordToggle");


    if (password.type === "password") {

        password.type = "text";

        button.innerText = "Hide";

    } else {

        password.type = "password";

        button.innerText = "Show";

    }

}


function validateLoginForm() {

    const email =
        document.getElementById("email")
        .value
        .trim();

    const password =
        document.getElementById("password")
        .value;


    if (email === "") {

        alert(
            "Please enter your email address."
        );

        return false;

    }


    const emailPattern =
        /^[^\s@]+@[^\s@]+\.[^\s@]+$/;


    if (!emailPattern.test(email)) {

        alert(
            "Please enter a valid email address."
        );

        return false;

    }


    if (password === "") {

        alert(
            "Please enter your password."
        );

        return false;

    }


    return true;

}

</script>

</body>

</html>