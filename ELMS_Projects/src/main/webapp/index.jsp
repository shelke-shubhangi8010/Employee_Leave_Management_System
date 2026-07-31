<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>ELMS | Employee Leave Management System</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", Arial, sans-serif;
}

body {

    min-height: 100vh;

    background:
        linear-gradient(
            135deg,
            #0f172a,
            #1e3a8a,
            #2563eb
        );

    display: flex;

    justify-content: center;

    align-items: center;

    position: relative;

    overflow: hidden;
}


/* ================= BACKGROUND ================= */

.circle {

    position: absolute;

    border-radius: 50%;

    background:
        rgba(255,255,255,0.06);
}

.circle-one {

    width: 400px;
    height: 400px;

    left: -150px;
    top: -120px;
}

.circle-two {

    width: 500px;
    height: 500px;

    right: -200px;
    bottom: -180px;
}


/* ================= CONTAINER ================= */

.container {

    width: 900px;

    max-width: 92%;

    position: relative;

    z-index: 5;
}


/* ================= HEADER ================= */

.header {

    text-align: center;

    color: white;

    margin-bottom: 30px;
}

.logo {

    width: 75px;
    height: 75px;

    margin: 0 auto 15px;

    border-radius: 21px;

    background:
        rgba(255,255,255,0.15);

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 32px;

    font-weight: 700;

    box-shadow:
        0 15px 35px rgba(0,0,0,0.20);
}

.header h1 {

    font-size: 30px;

    margin-bottom: 7px;
}

.header p {

    color: #dbeafe;

    font-size: 13px;
}


/* ================= CARDS ================= */

.cards {

    display: grid;

    grid-template-columns:
        repeat(2, 1fr);

    gap: 22px;
}

.card {

    background:
        rgba(255,255,255,0.97);

    border-radius: 20px;

    padding: 30px;

    text-decoration: none;

    color: #1e293b;

    box-shadow:
        0 20px 50px rgba(0,0,0,0.22);

    transition: 0.3s;
}

.card:hover {

    transform: translateY(-6px);

    box-shadow:
        0 28px 60px rgba(0,0,0,0.28);
}

.card-icon {

    width: 58px;
    height: 58px;

    border-radius: 15px;

    background: #eff6ff;

    color: #2563eb;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 25px;

    margin-bottom: 20px;
}

.card h2 {

    font-size: 20px;

    color: #111827;

    margin-bottom: 8px;
}

.card p {

    color: #64748b;

    font-size: 12px;

    line-height: 1.6;

    margin-bottom: 20px;
}

.card-button {

    display: inline-flex;

    align-items: center;

    justify-content: center;

    padding: 10px 17px;

    border-radius: 9px;

    background: #2563eb;

    color: white;

    font-size: 12px;

    font-weight: 700;
}


/* ================= FEATURES ================= */

.features {

    display: flex;

    justify-content: center;

    gap: 25px;

    margin-top: 25px;

    color: #dbeafe;

    font-size: 11px;
}

.feature {

    display: flex;

    align-items: center;

    gap: 6px;
}


/* ================= FOOTER ================= */

.footer {

    text-align: center;

    color: rgba(255,255,255,0.65);

    font-size: 10px;

    margin-top: 25px;
}


/* ================= RESPONSIVE ================= */

@media (max-width: 650px) {

    .cards {

        grid-template-columns: 1fr;
    }

    .features {

        flex-direction: column;

        align-items: center;

        gap: 8px;
    }

    .header h1 {

        font-size: 24px;
    }
}

</style>

</head>

<body>


<div class="circle circle-one"></div>

<div class="circle circle-two"></div>


<div class="container">


    <!-- HEADER -->

    <div class="header">

        <div class="logo">
            E
        </div>

        <h1>
            Employee Leave Management System
        </h1>

        <p>
            A centralized platform for efficient leave management
        </p>

    </div>


    <!-- CARDS -->

    <div class="cards">


        <!-- ADMIN -->

        <a
            href="admin-login.jsp"
            class="card">

            <div class="card-icon">
                A
            </div>

            <h2>
                Admin Portal
            </h2>

            <p>
                Manage departments, employees, leave requests,
                approvals and reports from one centralized dashboard.
            </p>

            <span class="card-button">
                Admin Login →
            </span>

        </a>


        <!-- EMPLOYEE -->

        <a
            href="employee-login.jsp"
            class="card">

            <div class="card-icon">
                E
            </div>

            <h2>
                Employee Portal
            </h2>

            <p>
                Apply for leave, track request status, view
                administrator feedback and manage your profile.
            </p>

            <span class="card-button">
                Employee Login →
            </span>

        </a>

    </div>


    <!-- FEATURES -->

    <div class="features">

        <div class="feature">
            ✓ Secure Login
        </div>

        <div class="feature">
            ✓ Leave Tracking
        </div>

        <div class="feature">
            ✓ Admin Approval
        </div>

        <div class="feature">
            ✓ Leave Reports
        </div>

    </div>


    <!-- FOOTER -->

    <div class="footer">

        © 2026 Employee Leave Management System

    </div>

</div>

</body>

</html>