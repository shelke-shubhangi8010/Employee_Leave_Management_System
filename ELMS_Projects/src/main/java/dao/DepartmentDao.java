package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import model.Department;
import util.DBConnection;

public class DepartmentDao {

    Connection con = null;

    public DepartmentDao() {

        con = DBConnection.getConnection();

    }

    // ================= Add Department =================

    public boolean addDepartment(Department dept) {

        boolean status = false;

        try {

            String sql = "INSERT INTO department(dept_name) VALUES(?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, dept.getDeptName());

            int i = ps.executeUpdate();

            if (i > 0) {

                status = true;

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;

    }

    // ================= View All Departments =================

    public ArrayList<Department> getAllDepartments() {

        ArrayList<Department> list = new ArrayList<>();

        try {

            String sql = "SELECT * FROM department ORDER BY dept_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Department d = new Department();

                d.setDeptId(rs.getInt("dept_id"));

                d.setDeptName(rs.getString("dept_name"));

                list.add(d);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return list;

    }

    // ================= Get Department By ID =================

    public Department getDepartmentById(int id) {

        Department dept = null;

        try {

            String sql = "SELECT * FROM department WHERE dept_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                dept = new Department();

                dept.setDeptId(rs.getInt("dept_id"));

                dept.setDeptName(rs.getString("dept_name"));

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return dept;

    }

    // ================= Update Department =================

    public boolean updateDepartment(Department dept) {

        boolean status = false;

        try {

            String sql = "UPDATE department SET dept_name=? WHERE dept_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, dept.getDeptName());

            ps.setInt(2, dept.getDeptId());

            int i = ps.executeUpdate();

            if (i > 0) {

                status = true;

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;

    }

    // ================= Delete Department =================

    public boolean deleteDepartment(int id) {

        boolean status = false;

        try {

            String sql = "DELETE FROM department WHERE dept_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            int i = ps.executeUpdate();

            if (i > 0) {

                status = true;

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;

    }
 // =========================================================
 // COUNT DEPARTMENTS
 // =========================================================

 public int getDepartmentCount() {

     int count = 0;

     String sql = "SELECT COUNT(*) FROM department";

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

}
