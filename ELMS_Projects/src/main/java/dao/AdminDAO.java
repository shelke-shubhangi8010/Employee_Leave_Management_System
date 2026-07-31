package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import model.Admin;
import util.DBConnection;

public class AdminDAO {

    Connection con;

    public AdminDAO() {

        con = DBConnection.getConnection();

    }

    // ================= Admin Login =================

    public Admin loginAdmin(String email, String password) {

        Admin admin = null;

        try {

            String sql = "SELECT * FROM admin WHERE email=? AND password=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                admin = new Admin();

                admin.setAdminId(rs.getInt("admin_id"));
                admin.setName(rs.getString("name"));
                admin.setEmail(rs.getString("email"));
                admin.setPassword(rs.getString("password"));

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return admin;

    }

}
