package controller.admin;

import business.AccountsJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "AdminUpdateIsUseAccountController", urlPatterns = {"/admin/accounts/update_is_use"})
public class AdminUpdateIsUseAccountController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/accounts");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String account = request.getParameter("account");
        String isUse = request.getParameter("isUse");
        if (account == null || account.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/accounts");
            return;
        }
        new AccountsJpaController().updateIsUse(account, Boolean.parseBoolean(isUse));
        response.sendRedirect(request.getContextPath() + "/admin/accounts");
    }
}
