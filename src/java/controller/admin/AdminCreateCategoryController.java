package controller.admin;

import business.CategoriesJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Categories;

@WebServlet(name = "AdminCreateCategoryController", urlPatterns = {"/admin/categories/create"})
public class AdminCreateCategoryController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("form", "create");
        request.getRequestDispatcher("/WEB-INF/admin/categories/form.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setCharacterEncoding("UTF-8");

            String categoryName = request.getParameter("categoryName");
            String memo = request.getParameter("memo");

            Categories c = new Categories();
            c.setCategoryName(categoryName);
            c.setMemo(memo);

            new CategoriesJpaController().create(c);
            response.sendRedirect(request.getContextPath() + "/admin/categories");

        } catch (Exception ex) {
            Logger.getLogger(AdminCreateCategoryController.class.getName()).log(Level.SEVERE, null, ex);
            request.setAttribute("err", ex.toString());
            request.setAttribute("form", "create");
            request.getRequestDispatcher("/WEB-INF/admin/categories/form.jsp").forward(request, response);
        }
    }
}
