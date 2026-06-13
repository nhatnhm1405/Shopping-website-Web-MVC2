package controller.manager;

import business.ProductsJpaController;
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

@WebServlet(name = "ManagerDeleteProductController", urlPatterns = {"/manager/products/delete"})
public class ManagerDeleteProductController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/manager/products");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String productId = request.getParameter("productId");
            new ProductsJpaController().destroy(productId);
            response.sendRedirect(request.getContextPath() + "/manager/products");
        } catch (IllegalOrphanException | NonexistentEntityException ex) {
            Logger.getLogger(ManagerDeleteProductController.class.getName()).log(Level.SEVERE, null, ex);
            response.sendRedirect(request.getContextPath() + "/admin/categories");
        }
    }
}
