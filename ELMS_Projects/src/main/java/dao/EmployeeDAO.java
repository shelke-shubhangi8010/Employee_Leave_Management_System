package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import model.Employee;
import util.DBConnection;

public class EmployeeDAO {

    private Connection con;

    public EmployeeDAO() {
        con = DBConnection.getConnection();
    }

    // =========================================================
    // CHECK EMPLOYEE CODE
    // =========================================================

    public boolean isEmployeeCodeExists(String employeeCode) {

        boolean exists = false;

        String sql = "SELECT emp_id FROM employee WHERE employee_code=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, employeeCode);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    exists = true;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return exists;
    }

    // =========================================================
    // CHECK EMAIL
    // =========================================================

    public boolean isEmailExists(String email) {

        boolean exists = false;

        String sql = "SELECT emp_id FROM employee WHERE email=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    exists = true;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return exists;
    }

    // =========================================================
    // ADD EMPLOYEE
    // =========================================================

    public boolean addEmployee(Employee emp) {

        boolean status = false;

        String sql =
            "INSERT INTO employee " +
            "(employee_code, name, email, password, department_id, " +
            "designation, phone, joining_date) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, emp.getEmployeeCode());
            ps.setString(2, emp.getName());
            ps.setString(3, emp.getEmail());
            ps.setString(4, emp.getPassword());
            ps.setInt(5, emp.getDepartmentId());
            ps.setString(6, emp.getDesignation());
            ps.setString(7, emp.getPhone());
            ps.setString(8, emp.getJoiningDate());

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
    // EMPLOYEE LOGIN
    // =========================================================

    public Employee loginEmployee(String email, String password) {

        Employee emp = null;

        String sql =
            "SELECT * FROM employee " +
            "WHERE email=? AND password=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    emp = extractEmployee(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return emp;
    }

    // =========================================================
    // GET ALL EMPLOYEES
    // =========================================================

    public ArrayList<Employee> getAllEmployees() {

        ArrayList<Employee> list = new ArrayList<>();

        String sql =
            "SELECT * FROM employee ORDER BY emp_id DESC";

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Employee emp = extractEmployee(rs);

                list.add(emp);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // =========================================================
    // GET EMPLOYEE BY ID
    // =========================================================

    public Employee getEmployeeById(int empId) {

        Employee emp = null;

        String sql =
            "SELECT * FROM employee WHERE emp_id=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, empId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    emp = extractEmployee(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return emp;
    }

    // =========================================================
    // UPDATE EMPLOYEE
    // =========================================================

    public boolean updateEmployee(Employee emp) {

        boolean status = false;

        String sql =
            "UPDATE employee SET " +
            "employee_code=?, " +
            "name=?, " +
            "email=?, " +
            "department_id=?, " +
            "designation=?, " +
            "phone=?, " +
            "joining_date=? " +
            "WHERE emp_id=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, emp.getEmployeeCode());
            ps.setString(2, emp.getName());
            ps.setString(3, emp.getEmail());
            ps.setInt(4, emp.getDepartmentId());
            ps.setString(5, emp.getDesignation());
            ps.setString(6, emp.getPhone());
            ps.setString(7, emp.getJoiningDate());
            ps.setInt(8, emp.getEmpId());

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
    // UPDATE EMPLOYEE WITH PASSWORD
    // =========================================================

    public boolean updateEmployeeWithPassword(Employee emp) {

        boolean status = false;

        String sql =
            "UPDATE employee SET " +
            "employee_code=?, " +
            "name=?, " +
            "email=?, " +
            "password=?, " +
            "department_id=?, " +
            "designation=?, " +
            "phone=?, " +
            "joining_date=? " +
            "WHERE emp_id=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, emp.getEmployeeCode());
            ps.setString(2, emp.getName());
            ps.setString(3, emp.getEmail());
            ps.setString(4, emp.getPassword());
            ps.setInt(5, emp.getDepartmentId());
            ps.setString(6, emp.getDesignation());
            ps.setString(7, emp.getPhone());
            ps.setString(8, emp.getJoiningDate());
            ps.setInt(9, emp.getEmpId());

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
    // DELETE EMPLOYEE
    // =========================================================

    public boolean deleteEmployee(int empId) {

        boolean status = false;

        String sql =
            "DELETE FROM employee WHERE emp_id=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, empId);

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
    // GET EMPLOYEE BY CODE
    // =========================================================

    public Employee getEmployeeByCode(String employeeCode) {

        Employee emp = null;

        String sql =
            "SELECT * FROM employee WHERE employee_code=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, employeeCode);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    emp = extractEmployee(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return emp;
    }

    // =========================================================
    // UPDATE PHONE
    // =========================================================

    public boolean updatePhone(int empId, String phone) {

        boolean status = false;

        String sql =
            "UPDATE employee SET phone=? WHERE emp_id=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, phone);
            ps.setInt(2, empId);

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
    // CHANGE PASSWORD
    // =========================================================

    public boolean changePassword(int empId, String oldPassword,
                                  String newPassword) {

        boolean status = false;

        String checkSql =
            "SELECT emp_id FROM employee " +
            "WHERE emp_id=? AND password=?";

        try (PreparedStatement checkPs =
                con.prepareStatement(checkSql)) {

            checkPs.setInt(1, empId);
            checkPs.setString(2, oldPassword);

            try (ResultSet rs = checkPs.executeQuery()) {

                if (rs.next()) {

                    String updateSql =
                        "UPDATE employee SET password=? " +
                        "WHERE emp_id=?";

                    try (PreparedStatement updatePs =
                            con.prepareStatement(updateSql)) {

                        updatePs.setString(1, newPassword);
                        updatePs.setInt(2, empId);

                        int rows =
                            updatePs.executeUpdate();

                        if (rows > 0) {
                            status = true;
                        }
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // =========================================================
    // COUNT EMPLOYEES
    // =========================================================

    public int getEmployeeCount() {

        int count = 0;

        String sql = "SELECT COUNT(*) FROM employee";

        try (PreparedStatement ps = con.prepareStatement(sql);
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
    // PRIVATE METHOD : CONVERT RESULTSET TO EMPLOYEE
    // =========================================================

    private Employee extractEmployee(ResultSet rs)
            throws Exception {

        Employee emp = new Employee();

        emp.setEmpId(rs.getInt("emp_id"));

        emp.setEmployeeCode(
            rs.getString("employee_code")
        );

        emp.setName(
            rs.getString("name")
        );

        emp.setEmail(
            rs.getString("email")
        );

        emp.setPassword(
            rs.getString("password")
        );

        emp.setDepartmentId(
            rs.getInt("department_id")
        );

        emp.setDesignation(
            rs.getString("designation")
        );

        emp.setPhone(
            rs.getString("phone")
        );

        emp.setJoiningDate(
            rs.getString("joining_date")
        );

        return emp;
    }
}