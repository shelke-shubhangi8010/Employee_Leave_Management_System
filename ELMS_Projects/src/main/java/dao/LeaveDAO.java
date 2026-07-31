package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import model.LeaveRequest;
import util.DBConnection;

public class LeaveDAO {

    private Connection con;

    public LeaveDAO() {
        con = DBConnection.getConnection();
    }

    // =========================================================
    // APPLY LEAVE
    // =========================================================

    public boolean applyLeave(LeaveRequest leave) {

        boolean status = false;

        String sql =
            "INSERT INTO leave_request " +
            "(employee_code, leave_type, from_date, to_date, reason, status, admin_comment) " +
            "VALUES (?, ?, ?, ?, ?, 'Pending', NULL)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, leave.getEmployeeCode());
            ps.setString(2, leave.getLeaveType());
            ps.setString(3, leave.getFromDate());
            ps.setString(4, leave.getToDate());
            ps.setString(5, leave.getReason());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // =========================================================
    // GET ALL LEAVE REQUESTS
    // =========================================================

    public ArrayList<LeaveRequest> getAllLeaves() {

        ArrayList<LeaveRequest> list =
            new ArrayList<>();

        String sql =
            "SELECT * FROM leave_request " +
            "ORDER BY leave_id DESC";

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                LeaveRequest leave =
                    extractLeave(rs);

                list.add(leave);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // =========================================================
    // GET EMPLOYEE LEAVES
    // =========================================================

    public ArrayList<LeaveRequest> getEmployeeLeaves(
            String employeeCode) {

        ArrayList<LeaveRequest> list =
            new ArrayList<>();

        String sql =
            "SELECT * FROM leave_request " +
            "WHERE employee_code=? " +
            "ORDER BY leave_id DESC";

        try (PreparedStatement ps =
                con.prepareStatement(sql)) {

            ps.setString(1, employeeCode);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    LeaveRequest leave =
                        extractLeave(rs);

                    list.add(leave);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // =========================================================
    // GET LEAVE BY ID
    // =========================================================

    public LeaveRequest getLeaveById(int leaveId) {

        LeaveRequest leave = null;

        String sql =
            "SELECT * FROM leave_request " +
            "WHERE leave_id=?";

        try (PreparedStatement ps =
                con.prepareStatement(sql)) {

            ps.setInt(1, leaveId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    leave = extractLeave(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return leave;
    }

    // =========================================================
    // APPROVE LEAVE
    // =========================================================

    public boolean approveLeave(
            int leaveId,
            String adminComment) {

        boolean status = false;

        String sql =
            "UPDATE leave_request " +
            "SET status='Approved', admin_comment=? " +
            "WHERE leave_id=?";

        try (PreparedStatement ps =
                con.prepareStatement(sql)) {

            ps.setString(1, adminComment);
            ps.setInt(2, leaveId);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // =========================================================
    // REJECT LEAVE
    // =========================================================

    public boolean rejectLeave(
            int leaveId,
            String adminComment) {

        boolean status = false;

        String sql =
            "UPDATE leave_request " +
            "SET status='Rejected', admin_comment=? " +
            "WHERE leave_id=?";

        try (PreparedStatement ps =
                con.prepareStatement(sql)) {

            ps.setString(1, adminComment);
            ps.setInt(2, leaveId);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // =========================================================
    // COUNT ALL LEAVE REQUESTS
    // =========================================================

    public int getTotalLeaveCount() {

        return getCount(
            "SELECT COUNT(*) FROM leave_request"
        );
    }

    // =========================================================
    // COUNT PENDING LEAVES
    // =========================================================

    public int getPendingLeaveCount() {

        return getCount(
            "SELECT COUNT(*) FROM leave_request " +
            "WHERE status='Pending'"
        );
    }

    // =========================================================
    // COUNT APPROVED LEAVES
    // =========================================================

    public int getApprovedLeaveCount() {

        return getCount(
            "SELECT COUNT(*) FROM leave_request " +
            "WHERE status='Approved'"
        );
    }

    // =========================================================
    // COUNT REJECTED LEAVES
    // =========================================================

    public int getRejectedLeaveCount() {

        return getCount(
            "SELECT COUNT(*) FROM leave_request " +
            "WHERE status='Rejected'"
        );
    }

    // =========================================================
    // EMPLOYEE TOTAL LEAVES
    // =========================================================

    public int getEmployeeTotalLeaveCount(
            String employeeCode) {

        return getCount(
            "SELECT COUNT(*) FROM leave_request " +
            "WHERE employee_code='"
            + escapeValue(employeeCode)
            + "'"
        );
    }

    // =========================================================
    // EMPLOYEE PENDING LEAVES
    // =========================================================

    public int getEmployeePendingLeaveCount(
            String employeeCode) {

        return getCount(
            "SELECT COUNT(*) FROM leave_request " +
            "WHERE employee_code='"
            + escapeValue(employeeCode)
            + "' AND status='Pending'"
        );
    }

    // =========================================================
    // EMPLOYEE APPROVED LEAVES
    // =========================================================

    public int getEmployeeApprovedLeaveCount(
            String employeeCode) {

        return getCount(
            "SELECT COUNT(*) FROM leave_request " +
            "WHERE employee_code='"
            + escapeValue(employeeCode)
            + "' AND status='Approved'"
        );
    }

    // =========================================================
    // EMPLOYEE REJECTED LEAVES
    // =========================================================

    public int getEmployeeRejectedLeaveCount(
            String employeeCode) {

        return getCount(
            "SELECT COUNT(*) FROM leave_request " +
            "WHERE employee_code='"
            + escapeValue(employeeCode)
            + "' AND status='Rejected'"
        );
    }

    // =========================================================
    // COMMON COUNT METHOD
    // =========================================================

    private int getCount(String sql) {

        int count = 0;

        try (PreparedStatement ps =
                con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {

                count = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    // =========================================================
    // ESCAPE VALUE
    // =========================================================

    private String escapeValue(String value) {

        if (value == null) {
            return "";
        }

        return value.replace("'", "''");
    }

    // =========================================================
    // RESULTSET -> LeaveRequest
    // =========================================================

    private LeaveRequest extractLeave(
            ResultSet rs) throws Exception {

        LeaveRequest leave =
            new LeaveRequest();

        leave.setLeaveId(
            rs.getInt("leave_id")
        );

        leave.setEmployeeCode(
            rs.getString("employee_code")
        );

        leave.setLeaveType(
            rs.getString("leave_type")
        );

        leave.setFromDate(
            rs.getString("from_date")
        );

        leave.setToDate(
            rs.getString("to_date")
        );

        leave.setReason(
            rs.getString("reason")
        );

        leave.setStatus(
            rs.getString("status")
        );

        leave.setAdminComment(
            rs.getString("admin_comment")
        );

        return leave;
    }
}