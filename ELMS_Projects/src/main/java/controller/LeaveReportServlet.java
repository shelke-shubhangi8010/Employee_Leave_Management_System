package controller;

import java.io.IOException;

import java.time.LocalDate;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.LeaveDAO;
import model.LeaveRequest;

public class LeaveReportServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private LeaveDAO leaveDAO;

    @Override
    public void init() throws ServletException {
        leaveDAO = new LeaveDAO();
    }

    // =========================================================
    // GET : GENERATE / VIEW REPORT
    // =========================================================

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // -----------------------------------------------------
        // ADMIN SESSION CHECK
        // -----------------------------------------------------

        HttpSession session =
            request.getSession(false);

        if (session == null
                || session.getAttribute("admin") == null) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin-login.jsp"
            );

            return;
        }

        // -----------------------------------------------------
        // Get Filters
        // -----------------------------------------------------

        String employeeCode =
            request.getParameter("employeeCode");

        String status =
            request.getParameter("status");

        String fromDate =
            request.getParameter("fromDate");

        String toDate =
            request.getParameter("toDate");

        // Remove spaces

        if (employeeCode == null) {
            employeeCode = "";
        } else {
            employeeCode =
                employeeCode.trim().toUpperCase();
        }

        if (status == null) {
            status = "";
        } else {
            status = status.trim();
        }

        if (fromDate == null) {
            fromDate = "";
        } else {
            fromDate = fromDate.trim();
        }

        if (toDate == null) {
            toDate = "";
        } else {
            toDate = toDate.trim();
        }

        // -----------------------------------------------------
        // Get all leaves
        // -----------------------------------------------------

        ArrayList<LeaveRequest> allLeaves =
            leaveDAO.getAllLeaves();

        ArrayList<LeaveRequest> filteredLeaves =
            new ArrayList<>();

        LocalDate from = null;
        LocalDate to = null;

        // -----------------------------------------------------
        // Parse Dates
        // -----------------------------------------------------

        try {

            if (!fromDate.isEmpty()) {
                from = LocalDate.parse(fromDate);
            }

            if (!toDate.isEmpty()) {
                to = LocalDate.parse(toDate);
            }

        } catch (Exception e) {

            request.setAttribute(
                "reportError",
                "Please select valid dates."
            );

            fromDate = "";
            toDate = "";
        }

        // -----------------------------------------------------
        // Validate Date Range
        // -----------------------------------------------------

        if (from != null
                && to != null
                && from.isAfter(to)) {

            request.setAttribute(
                "reportError",
                "From Date cannot be after To Date."
            );

            from = null;
            to = null;
        }

        // -----------------------------------------------------
        // Filter Leaves
        // -----------------------------------------------------

        for (LeaveRequest leave : allLeaves) {

            boolean matches = true;

            // Employee Code Filter

            if (!employeeCode.isEmpty()) {

                if (leave.getEmployeeCode() == null
                        || !leave.getEmployeeCode()
                        .equalsIgnoreCase(employeeCode)) {

                    matches = false;
                }
            }

            // Status Filter

            if (matches
                    && !status.isEmpty()) {

                if (leave.getStatus() == null
                        || !leave.getStatus()
                        .equalsIgnoreCase(status)) {

                    matches = false;
                }
            }

            // From Date Filter

            if (matches
                    && from != null) {

                try {

                    LocalDate leaveFrom =
                        LocalDate.parse(
                            leave.getFromDate()
                        );

                    if (leaveFrom.isBefore(from)) {
                        matches = false;
                    }

                } catch (Exception e) {

                    matches = false;
                }
            }

            // To Date Filter

            if (matches
                    && to != null) {

                try {

                    LocalDate leaveTo =
                        LocalDate.parse(
                            leave.getToDate()
                        );

                    if (leaveTo.isAfter(to)) {
                        matches = false;
                    }

                } catch (Exception e) {

                    matches = false;
                }
            }

            if (matches) {
                filteredLeaves.add(leave);
            }
        }

        // -----------------------------------------------------
        // Summary Counts
        // -----------------------------------------------------

        int total = filteredLeaves.size();
        int pending = 0;
        int approved = 0;
        int rejected = 0;

        for (LeaveRequest leave :
                filteredLeaves) {

            String currentStatus =
                leave.getStatus();

            if ("Pending".equalsIgnoreCase(
                    currentStatus)) {

                pending++;

            } else if ("Approved".equalsIgnoreCase(
                    currentStatus)) {

                approved++;

            } else if ("Rejected".equalsIgnoreCase(
                    currentStatus)) {

                rejected++;
            }
        }

        // -----------------------------------------------------
        // Send Data to JSP
        // -----------------------------------------------------

        request.setAttribute(
            "leaveReports",
            filteredLeaves
        );

        request.setAttribute(
            "totalReports",
            total
        );

        request.setAttribute(
            "pendingReports",
            pending
        );

        request.setAttribute(
            "approvedReports",
            approved
        );

        request.setAttribute(
            "rejectedReports",
            rejected
        );

        request.setAttribute(
            "employeeCodeFilter",
            employeeCode
        );

        request.setAttribute(
            "statusFilter",
            status
        );

        request.setAttribute(
            "fromDateFilter",
            fromDate
        );

        request.setAttribute(
            "toDateFilter",
            toDate
        );

        // -----------------------------------------------------
        // Forward
        // -----------------------------------------------------

        request.getRequestDispatcher(
            "/admin/reports.jsp"
        ).forward(request, response);
    }

    // =========================================================
    // POST
    // =========================================================

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}