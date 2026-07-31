<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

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

    String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Apply Leave | ELMS</title>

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
   BREADCRUMB
========================================================= */

.breadcrumb {
    display: flex;
    align-items: center;

    gap: 8px;

    font-size: 12px;

    color: #64748b;

    margin-bottom: 22px;
}

.breadcrumb a {
    color: #2563eb;
    text-decoration: none;
}

.breadcrumb a:hover {
    text-decoration: underline;
}

/* =========================================================
   ALERT
========================================================= */

.alert {
    max-width: 850px;

    margin: 0 auto 20px;

    padding: 13px 16px;

    border-radius: 10px;

    font-size: 13px;

    font-weight: 500;
}

.alert-error {
    color: #991b1b;

    background: #fee2e2;

    border: 1px solid #fecaca;
}

/* =========================================================
   FORM CARD
========================================================= */

.form-card {
    max-width: 850px;

    margin: 0 auto;

    background: white;

    border: 1px solid #e5e7eb;

    border-radius: 18px;

    overflow: hidden;

    box-shadow:
        0 10px 30px rgba(15,23,42,0.05);
}

.form-header {
    padding: 24px 28px;

    display: flex;
    align-items: center;

    gap: 15px;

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

    font-size: 24px;

    font-weight: 700;
}

.header-text h3 {
    font-size: 19px;

    color: #111827;

    margin-bottom: 4px;
}

.header-text p {
    font-size: 12px;
    color: #64748b;
}

/* =========================================================
   FORM BODY
========================================================= */

.form-body {
    padding: 30px;
}

.form-row {
    display: grid;

    grid-template-columns: 1fr 1fr;

    gap: 20px;
}

.form-group {
    margin-bottom: 22px;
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

.form-control {
    width: 100%;

    height: 50px;

    border: 1px solid #dbe2ea;

    border-radius: 10px;

    padding: 0 15px;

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

select.form-control {
    cursor: pointer;
}

/* =========================================================
   TEXTAREA
========================================================= */

textarea.form-control {
    height: 145px;

    padding: 14px 15px;

    resize: vertical;

    line-height: 1.5;
}

/* =========================================================
   HELPER TEXT
========================================================= */

.help-text {
    margin-top: 7px;

    font-size: 11px;

    color: #94a3b8;
}

/* =========================================================
   DATE INFO
========================================================= */

.date-note {
    margin-top: 10px;

    padding: 11px 13px;

    border-radius: 9px;

    background: #eff6ff;

    border: 1px solid #bfdbfe;

    color: #475569;

    font-size: 11px;

    line-height: 1.5;
}

/* =========================================================
   CHARACTER COUNTER
========================================================= */

.reason-footer {
    display: flex;

    justify-content: space-between;

    align-items: center;

    margin-top: 7px;
}

.reason-help {
    color: #94a3b8;

    font-size: 11px;
}

.char-count {
    color: #64748b;

    font-size: 11px;
}

/* =========================================================
   SUBMIT SECTION
========================================================= */

.form-actions {
    display: flex;

    justify-content: flex-end;

    gap: 12px;

    margin-top: 10px;

    padding-top: 24px;

    border-top: 1px solid #eef2f7;
}

.btn {
    min-width: 135px;

    height: 46px;

    border-radius: 9px;

    border: none;

    padding: 0 20px;

    font-size: 13px;

    font-weight: 600;

    cursor: pointer;

    text-decoration: none;

    display: inline-flex;

    align-items: center;

    justify-content: center;

    transition: 0.3s;
}

.btn-cancel {
    color: #475569;
    background: #f1f5f9;
}

.btn-cancel:hover {
    background: #e2e8f0;
}

.btn-primary {
    color: white;

    background:
        linear-gradient(
            135deg,
            #2563eb,
            #1d4ed8
        );
}

.btn-primary:hover {
    transform: translateY(-1px);

    box-shadow:
        0 8px 20px rgba(37,99,235,0.25);
}

/* =========================================================
   INFO BOX
========================================================= */

.info-box {
    max-width: 850px;

    margin: 20px auto 0;

    background: #fffbeb;

    border: 1px solid #fde68a;

    border-radius: 12px;

    padding: 15px 17px;
}

.info-title {
    color: #92400e;

    font-size: 12px;

    font-weight: 700;

    margin-bottom: 5px;
}

.info-text {
    color: #57534e;

    font-size: 11px;

    line-height: 1.6;
}

/* =========================================================
   RESPONSIVE
========================================================= */

@media (max-width: 800px) {

    .form-row {
        grid-template-columns: 1fr;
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

    .form-header,
    .form-body {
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
       class="nav-link active">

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


    <!-- TOPBAR -->

    <div class="topbar">

        <div class="page-heading">

            <h2>
                Apply for Leave
            </h2>

            <p>
                Submit a new leave request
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


        <!-- BREADCRUMB -->

        <div class="breadcrumb">

            <a href="employee-dashboard.jsp">
                Dashboard
            </a>

            <span>›</span>

            <span>
                Apply Leave
            </span>

        </div>


        <!-- =================================================
             ERROR MESSAGE
        ================================================== -->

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


        <!-- =================================================
             FORM CARD
        ================================================== -->

        <div class="form-card">


            <!-- HEADER -->

            <div class="form-header">

                <div class="header-icon">
                    ＋
                </div>

                <div class="header-text">

                    <h3>
                        Leave Application
                    </h3>

                    <p>
                        Complete the form below to submit your leave request.
                    </p>

                </div>

            </div>


            <!-- FORM BODY -->

            <div class="form-body">


                <form
                    action="<%= request.getContextPath() %>/ApplyLeaveServlet"
                    method="post"
                    onsubmit="return validateLeaveForm()">


                    <!-- =================================================
                         LEAVE TYPE + FROM DATE
                    ================================================== -->

                    <div class="form-row">


                        <!-- Leave Type -->

                        <div class="form-group">

                            <label class="form-label">

                                Leave Type

                                <span class="required">
                                    *
                                </span>

                            </label>


                            <select
                                name="leaveType"
                                id="leaveType"
                                class="form-control"
                                required>


                                <option value="">
                                    Select Leave Type
                                </option>


                                <option value="Casual Leave">
                                    Casual Leave
                                </option>


                                <option value="Sick Leave">
                                    Sick Leave
                                </option>


                                <option value="Earned Leave">
                                    Earned Leave
                                </option>


                                <option value="Maternity Leave">
                                    Maternity Leave
                                </option>


                                <option value="Paternity Leave">
                                    Paternity Leave
                                </option>


                                <option value="Unpaid Leave">
                                    Unpaid Leave
                                </option>

                            </select>


                            <div class="help-text">

                                Select the appropriate leave category.

                            </div>

                        </div>


                        <!-- From Date -->

                        <div class="form-group">

                            <label class="form-label">

                                From Date

                                <span class="required">
                                    *
                                </span>

                            </label>


                            <input
                                type="date"
                                name="fromDate"
                                id="fromDate"
                                class="form-control"
                                required>


                            <div class="help-text">

                                Select the first day of your leave.

                            </div>

                        </div>

                    </div>


                    <!-- =================================================
                         TO DATE
                    ================================================== -->

                    <div class="form-row">


                        <div class="form-group">

                            <label class="form-label">

                                To Date

                                <span class="required">
                                    *
                                </span>

                            </label>


                            <input
                                type="date"
                                name="toDate"
                                id="toDate"
                                class="form-control"
                                required>


                            <div class="help-text">

                                Select the last day of your leave.

                            </div>


                            <div
                                class="date-note"
                                id="dateSummary">

                                Select dates to calculate
                                the leave duration.

                            </div>

                        </div>


                        <!-- Employee -->

                        <div class="form-group">

                            <label class="form-label">
                                Applying Employee
                            </label>


                            <input
                                type="text"
                                class="form-control"
                                value="<%= employee.getName() %>
                                        (<%= employee.getEmployeeCode() %>)"
                                readonly
                                style="background:#f1f5f9;
                                       color:#64748b;
                                       cursor:not-allowed;">


                            <div class="help-text">

                                Your employee details are taken
                                automatically from your account.

                            </div>

                        </div>

                    </div>


                    <!-- =================================================
                         REASON
                    ================================================== -->

                    <div class="form-group">

                        <label class="form-label">

                            Reason for Leave

                            <span class="required">
                                *
                            </span>

                        </label>


                        <textarea
                            name="reason"
                            id="reason"
                            class="form-control"
                            maxlength="500"
                            placeholder="Please explain the reason for your leave..."
                            required></textarea>


                        <div class="reason-footer">

                            <span class="reason-help">
                                Minimum 10 characters required.
                            </span>

                            <span
                                class="char-count"
                                id="charCount">

                                0 / 500

                            </span>

                        </div>

                    </div>


                    <!-- =================================================
                         ACTIONS
                    ================================================== -->

                    <div class="form-actions">

                        <a
                            href="employee-dashboard.jsp"
                            class="btn btn-cancel">

                            Cancel

                        </a>


                        <button
                            type="submit"
                            class="btn btn-primary">

                            Submit Leave Request

                        </button>

                    </div>


                </form>

            </div>

        </div>


        <!-- =================================================
             INFO BOX
        ================================================== -->

        <div class="info-box">

            <div class="info-title">

                Important Information

            </div>

            <div class="info-text">

                Your leave request will be submitted with
                <strong>Pending</strong> status. The administrator
                will review it and either approve or reject the
                request with a comment. Please ensure that the
                selected dates and reason are accurate.

            </div>

        </div>


    </div>

</div>


<!-- =========================================================
     JAVASCRIPT
========================================================= -->

<script>

/* =========================================================
   SET MINIMUM DATE
========================================================= */

const today =
    new Date().toISOString().split("T")[0];

document.getElementById(
    "fromDate"
).setAttribute(
    "min",
    today
);

document.getElementById(
    "toDate"
).setAttribute(
    "min",
    today
);


/* =========================================================
   UPDATE TO-DATE MINIMUM
========================================================= */

document.getElementById(
    "fromDate"
).addEventListener(
    "change",
    function() {

        const fromDate =
            this.value;

        const toDate =
            document.getElementById(
                "toDate"
            );

        toDate.setAttribute(
            "min",
            fromDate
        );

        if (
            toDate.value !== ""
            && toDate.value < fromDate
        ) {

            toDate.value = "";

        }

        calculateDuration();

    }
);


/* =========================================================
   DATE CHANGE
========================================================= */

document.getElementById(
    "toDate"
).addEventListener(
    "change",
    calculateDuration
);


/* =========================================================
   CALCULATE LEAVE DAYS
========================================================= */

function calculateDuration() {

    const fromValue =
        document.getElementById(
            "fromDate"
        ).value;

    const toValue =
        document.getElementById(
            "toDate"
        ).value;

    const summary =
        document.getElementById(
            "dateSummary"
        );


    if (
        fromValue === ""
        || toValue === ""
    ) {

        summary.innerText =
            "Select dates to calculate the leave duration.";

        return;
    }


    const from =
        new Date(fromValue);

    const to =
        new Date(toValue);


    if (to < from) {

        summary.innerText =
            "To Date cannot be before From Date.";

        return;
    }


    const difference =
        to.getTime() -
        from.getTime();

    const days =
        Math.floor(
            difference /
            (1000 * 60 * 60 * 24)
        ) + 1;


    summary.innerText =
        "Leave duration: "
        + days
        + (days === 1
            ? " day"
            : " days");

}


/* =========================================================
   CHARACTER COUNT
========================================================= */

document.getElementById(
    "reason"
).addEventListener(
    "input",
    function() {

        const length =
            this.value.length;

        document.getElementById(
            "charCount"
        ).innerText =
            length + " / 500";

    }
);


/* =========================================================
   FORM VALIDATION
========================================================= */

function validateLeaveForm() {

    const leaveType =
        document.getElementById(
            "leaveType"
        ).value;

    const fromDate =
        document.getElementById(
            "fromDate"
        ).value;

    const toDate =
        document.getElementById(
            "toDate"
        ).value;

    const reason =
        document.getElementById(
            "reason"
        ).value.trim();


    // Leave Type

    if (leaveType === "") {

        alert(
            "Please select leave type."
        );

        return false;
    }


    // From Date

    if (fromDate === "") {

        alert(
            "Please select From Date."
        );

        return false;
    }


    // To Date

    if (toDate === "") {

        alert(
            "Please select To Date."
        );

        return false;
    }


    // Date comparison

    if (toDate < fromDate) {

        alert(
            "To Date cannot be before From Date."
        );

        return false;
    }


    // Reason

    if (reason === "") {

        alert(
            "Please enter reason for leave."
        );

        document.getElementById(
            "reason"
        ).focus();

        return false;
    }


    if (reason.length < 10) {

        alert(
            "Reason must contain at least 10 characters."
        );

        document.getElementById(
            "reason"
        ).focus();

        return false;
    }


    return true;
}

</script>

</body>

</html>