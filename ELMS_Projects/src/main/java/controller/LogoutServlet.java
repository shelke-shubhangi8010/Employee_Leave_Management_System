package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


public class LogoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
            request.getSession(false);

        if (session != null) {

            session.invalidate();
        }

        String role =
            request.getParameter("role");

        if ("admin".equalsIgnoreCase(role)) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin-login.jsp?msg=You have been logged out successfully"
            );

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/employee-login.jsp?msg=You have been logged out successfully"
            );
        }
    }


    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}