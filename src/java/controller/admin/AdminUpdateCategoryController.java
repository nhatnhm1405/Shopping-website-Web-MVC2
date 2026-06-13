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

@WebServlet(name = "AdminUpdateCategoryController", urlPatterns = {"/admin/categories/update"})
public class AdminUpdateCategoryController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        Integer typeId = Integer.parseInt(request.getParameter("typeId"));

        Categories c = new CategoriesJpaController().findCategories(typeId);

        request.setAttribute("form", "update");
        request.setAttribute("categoryUpdate", c);
        request.getRequestDispatcher("/WEB-INF/admin/categories/form.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setCharacterEncoding("UTF-8");

            int typeId = Integer.parseInt(request.getParameter("typeId"));
            String categoryName = request.getParameter("categoryName");
            String memo = request.getParameter("memo");

            CategoriesJpaController dao = new CategoriesJpaController();

            Categories c = dao.findCategories(typeId);
            c.setTypeId(typeId);
            c.setCategoryName(categoryName);
            c.setMemo(memo);

            dao.edit(c);
            response.sendRedirect(request.getContextPath() + "/admin/categories");

        } catch (Exception ex) {
            Logger.getLogger(AdminUpdateCategoryController.class.getName()).log(Level.SEVERE, null, ex);
            request.setAttribute("err", "Update category failed!");
            request.setAttribute("form", "update");
            request.getRequestDispatcher("/WEB-INF/admin/categories/form.jsp").forward(request, response);
        }
    }
}
