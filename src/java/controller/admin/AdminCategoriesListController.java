package controller.admin;

import business.CategoriesJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Categories;

@WebServlet(name = "AdminCategoriesListController", urlPatterns = {"/admin/categories"})
public class AdminCategoriesListController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Categories> list = new CategoriesJpaController().findCategoriesEntities();
        request.setAttribute("categoryList", list);
        request.getRequestDispatcher("/WEB-INF/admin/categories/list.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }
}
