
package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static Connection con = null;

    public static Connection getConnection() {

        try {

            if (con == null || con.isClosed()) {

                Class.forName("com.mysql.cj.jdbc.Driver");

                con = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/elmsProject_db",
                        "root",
                        "root"); // Change password if required

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return con;
    }

}
