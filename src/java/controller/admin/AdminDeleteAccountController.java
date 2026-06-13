package controller.admin;

import business.AccountsJpaController;
import business.exceptions.IllegalOrphanException;
import business.exceptions.NonexistentEntityException;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "AdminDeleteAccountController", urlPatterns = {"/admin/accounts/delete"})
public class AdminDeleteAccountController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/accounts");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String account = request.getParameter("account");
            if (account == null || account.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/admin/accounts");
                return;
            }
            new AccountsJpaController().destroy(account);
            response.sendRedirect(request.getContextPath() + "/admin/accounts");
        } catch (IllegalOrphanException | NonexistentEntityException ex) {
            Logger.getLogger(AdminDeleteAccountController.class.getName()).log(Level.SEVERE, null, ex);
            response.sendRedirect(request.getContextPath() + "/admin/accounts");
        }
    }
}
