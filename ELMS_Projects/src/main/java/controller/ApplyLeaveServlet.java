package controller;

import java.io.IOException;

import java.time.LocalDate;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.LeaveDAO;
import model.Employee;
import model.LeaveRequest;

public class ApplyLeaveServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private LeaveDAO leaveDAO;

    @Override
    public void init() throws ServletException {

        leaveDAO = new LeaveDAO();
    }

    // =========================================================
    // POST : APPLY LEAVE
    // =========================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // =====================================================
        // EMPLOYEE SESSION CHECK
        // =====================================================

        HttpSession session =
            request.getSession(false);

        if (session == null
                || session.getAttribute("employee") == null) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee-login.jsp"
            );

            return;
        }

        Employee employee =
            (Employee) session.getAttribute("employee");

        // =====================================================
        // GET PARAMETERS
        // =====================================================

        String leaveType =
            request.getParameter("leaveType");

        String fromDate =
            request.getParameter("fromDate");

        String toDate =
            request.getParameter("toDate");

        String reason =
            request.getParameter("reason");

        // =====================================================
        // BASIC VALIDATION
        // =====================================================

        if (leaveType == null
                || leaveType.trim().isEmpty()
                || fromDate == null
                || fromDate.trim().isEmpty()
                || toDate == null
                || toDate.trim().isEmpty()
                || reason == null
                || reason.trim().isEmpty()) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/apply-leave.jsp"
                + "?msg=Please fill all required fields"
            );

            return;
        }

        leaveType = leaveType.trim();
        fromDate = fromDate.trim();
        toDate = toDate.trim();
        reason = reason.trim();

        // =====================================================
        // REASON VALIDATION
        // =====================================================

        if (reason.length() < 10) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/apply-leave.jsp"
                + "?msg=Reason must contain at least 10 characters"
            );

            return;
        }

        if (reason.length() > 500) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/apply-leave.jsp"
                + "?msg=Reason cannot exceed 500 characters"
            );

            return;
        }

        // =====================================================
        // DATE VALIDATION
        // =====================================================

        LocalDate from;
        LocalDate to;

        try {

            from = LocalDate.parse(fromDate);

            to = LocalDate.parse(toDate);

        } catch (Exception e) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/apply-leave.jsp"
                + "?msg=Please select valid dates"
            );

            return;
        }

        // From date cannot be after To date

        if (from.isAfter(to)) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/apply-leave.jsp"
                + "?msg=From date cannot be after To date"
            );

            return;
        }

        // Past date validation

        if (from.isBefore(LocalDate.now())) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/apply-leave.jsp"
                + "?msg=Leave cannot be applied for a past date"
            );

            return;
        }

        // =====================================================
        // LEAVE TYPE VALIDATION
        // =====================================================

        if (!leaveType.equals("Casual Leave")
                && !leaveType.equals("Sick Leave")
                && !leaveType.equals("Earned Leave")
                && !leaveType.equals("Maternity Leave")
                && !leaveType.equals("Paternity Leave")
                && !leaveType.equals("Unpaid Leave")) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/apply-leave.jsp"
                + "?msg=Please select a valid leave type"
            );

            return;
        }

        // =====================================================
        // CREATE LEAVE OBJECT
        // =====================================================

        LeaveRequest leave =
            new LeaveRequest();

        // Employee code comes from session,
        // not from the form.

        leave.setEmployeeCode(
            employee.getEmployeeCode()
        );

        leave.setLeaveType(leaveType);

        leave.setFromDate(fromDate);

        leave.setToDate(toDate);

        leave.setReason(reason);

        // =====================================================
        // SAVE
        // =====================================================

        boolean result =
            leaveDAO.applyLeave(leave);

        if (result) {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/my-leaves.jsp"
                + "?msg=Leave request submitted successfully"
            );

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/employee/apply-leave.jsp"
                + "?msg=Unable to submit leave request"
            );
        }
    }

    // =========================================================
    // GET
    // =========================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
            request.getContextPath()
            + "/employee/apply-leave.jsp"
        );
    }
}