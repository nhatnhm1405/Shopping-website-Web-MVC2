package controller.admin;

import business.CategoriesJpaController;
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

@WebServlet(name = "AdminDeleteCategoryController", urlPatterns = {"/admin/categories/delete"})
public class AdminDeleteCategoryController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/categories");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int typeId = Integer.parseInt(request.getParameter("typeId"));
            new CategoriesJpaController().destroy(typeId);
            response.sendRedirect(request.getContextPath() + "/admin/categories");

        } catch (IllegalOrphanException | NonexistentEntityException | NumberFormatException ex) {
            Logger.getLogger(AdminDeleteCategoryController.class.getName()).log(Level.SEVERE, null, ex);
            response.sendRedirect(request.getContextPath() + "/admin/categories");
        }
    }
}
