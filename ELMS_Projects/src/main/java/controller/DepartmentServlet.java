package controller;

import java.io.IOException;

import dao.DepartmentDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Admin;
import model.Department;

public class DepartmentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private DepartmentDao departmentDao;

    @Override
    public void init() throws ServletException {
        departmentDao = new DepartmentDao();
    }

    // =========================
    // POST : Add Department
    // =========================

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Admin session check
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {

            response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp"
            );

            return;
        }

        String action = request.getParameter("action");

        // If action is not provided, default to add
        if (action == null || action.trim().isEmpty()) {
            action = "add";
        }

        // =========================
        // ADD DEPARTMENT
        // =========================

        if ("add".equalsIgnoreCase(action)) {

            String deptName = request.getParameter("deptName");

            if (deptName == null || deptName.trim().isEmpty()) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/add-department.jsp?msg=Department name is required"
                );

                return;
            }

            deptName = deptName.trim();

            // Minimum validation
            if (deptName.length() < 2) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/add-department.jsp?msg=Department name is too short"
                );

                return;
            }

            Department department = new Department();

            department.setDeptName(deptName);

            boolean result = departmentDao.addDepartment(department);

            if (result) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/department-list.jsp?msg=Department added successfully"
                );

            } else {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/add-department.jsp?msg=Department already exists or could not be added"
                );
            }
        }

        // =========================
        // UPDATE DEPARTMENT
        // =========================

        else if ("update".equalsIgnoreCase(action)) {

            String id = request.getParameter("deptId");
            String deptName = request.getParameter("deptName");

            if (id == null || deptName == null
                    || id.trim().isEmpty()
                    || deptName.trim().isEmpty()) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/department-list.jsp?msg=Invalid department data"
                );

                return;
            }

            try {

                int deptId = Integer.parseInt(id);

                Department department = new Department();

                department.setDeptId(deptId);
                department.setDeptName(deptName.trim());

                boolean result =
                    departmentDao.updateDepartment(department);

                if (result) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/admin/department-list.jsp?msg=Department updated successfully"
                    );

                } else {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/admin/department-list.jsp?msg=Department update failed"
                    );
                }

            } catch (NumberFormatException e) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/department-list.jsp?msg=Invalid department ID"
                );
            }
        }
    }

    // =========================
    // GET : Delete Department
    // =========================

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Admin session check
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {

            response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp"
            );

            return;
        }

        String action = request.getParameter("action");

        // =========================
        // DELETE DEPARTMENT
        // =========================

        if ("delete".equalsIgnoreCase(action)) {

            String id = request.getParameter("id");

            if (id == null || id.trim().isEmpty()) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/department-list.jsp?msg=Invalid department ID"
                );

                return;
            }

            try {

                int deptId = Integer.parseInt(id);

                boolean result =
                    departmentDao.deleteDepartment(deptId);

                if (result) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/admin/department-list.jsp?msg=Department deleted successfully"
                    );

                } else {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/admin/department-list.jsp?msg=Department could not be deleted"
                    );
                }

            } catch (NumberFormatException e) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/department-list.jsp?msg=Invalid department ID"
                );
            }

        } else {

            // Default redirect
            response.sendRedirect(
                request.getContextPath()
                + "/admin/department-list.jsp"
            );
        }
    }
}
