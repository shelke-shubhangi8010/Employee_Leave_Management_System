package controller;

import java.io.IOException;


import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.LeaveDAO;
import model.LeaveRequest;

public class LeaveApprovalServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private LeaveDAO leaveDAO;

    @Override
    public void init() throws ServletException {

        leaveDAO = new LeaveDAO();
    }

    // =========================================================
    // POST : APPROVE / REJECT LEAVE
    // =========================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // =====================================================
        // ADMIN SESSION CHECK
        // =====================================================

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

        // =====================================================
        // GET PARAMETERS
        // =====================================================

        String leaveIdValue =
            request.getParameter("leaveId");

        String action =
            request.getParameter("action");

        String comment =
            request.getParameter("adminComment");


        // =====================================================
        // BASIC VALIDATION
        // =====================================================

        if (leaveIdValue == null
                || leaveIdValue.trim().isEmpty()
                || action == null
                || action.trim().isEmpty()) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/leave-requests.jsp"
                + "?msg=Invalid leave request"
            );

            return;
        }


        int leaveId;

        try {

            leaveId =
                Integer.parseInt(leaveIdValue);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/leave-requests.jsp"
                + "?msg=Invalid leave ID"
            );

            return;
        }


        // =====================================================
        // CHECK REQUEST EXISTS
        // =====================================================

        LeaveRequest leave =
            leaveDAO.getLeaveById(leaveId);

        if (leave == null) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/leave-requests.jsp"
                + "?msg=Leave request not found"
            );

            return;
        }


        // =====================================================
        // ONLY PENDING REQUEST CAN BE PROCESSED
        // =====================================================

        if (!"Pending".equalsIgnoreCase(
                leave.getStatus())) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/leave-requests.jsp"
                + "?msg=This leave request has already been processed"
            );

            return;
        }


        // =====================================================
        // COMMENT VALIDATION
        // =====================================================

        if (comment == null) {
            comment = "";
        }

        comment = comment.trim();


        if (comment.length() < 3) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/leave-requests.jsp"
                + "?msg=Please enter an admin comment"
            );

            return;
        }


        if (comment.length() > 500) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/leave-requests.jsp"
                + "?msg=Admin comment cannot exceed 500 characters"
            );

            return;
        }


        // =====================================================
        // APPROVE
        // =====================================================

        if ("approve".equalsIgnoreCase(action)) {

            boolean result =
                leaveDAO.approveLeave(
                    leaveId,
                    comment
                );


            if (result) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/leave-requests.jsp"
                    + "?msg=Leave approved successfully"
                );

            } else {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/leave-requests.jsp"
                    + "?msg=Unable to approve leave"
                );
            }

            return;
        }


        // =====================================================
        // REJECT
        // =====================================================

        if ("reject".equalsIgnoreCase(action)) {

            boolean result =
                leaveDAO.rejectLeave(
                    leaveId,
                    comment
                );


            if (result) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/leave-requests.jsp"
                    + "?msg=Leave rejected successfully"
                );

            } else {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/leave-requests.jsp"
                    + "?msg=Unable to reject leave"
                );
            }

            return;
        }


        // =====================================================
        // INVALID ACTION
        // =====================================================

        response.sendRedirect(
            request.getContextPath()
            + "/admin/leave-requests.jsp"
            + "?msg=Invalid action"
        );
    }

    // =========================================================
    // GET : OPEN LEAVE REQUEST PAGE
    // =========================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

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

        response.sendRedirect(
            request.getContextPath()
            + "/admin/leave-requests.jsp"
        );
    }
}