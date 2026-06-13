package controller.manager;

import business.ProductsJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Products;

@WebServlet(name="ManagerSortProductController", urlPatterns={"/manager/products/sort"})
public class ManagerSortProductController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String sort = request.getParameter("sort");
        ProductsJpaController productDAO = new ProductsJpaController();
        List<Products> list;

        if (sort == null || sort.trim().isEmpty()) {
            list = productDAO.findProductsEntities();
        } else {
            switch (sort) {
                case "priceAsc":
                    list = productDAO.sortByPriceAsc();
                    break;
                case "priceDesc":
                    list = productDAO.sortByPriceDesc();
                    break;
                case "nameAsc":
                    list = productDAO.sortByNameAsc();
                    break;
                case "nameDesc":
                    list = productDAO.sortByNameDesc();
                    break;
                default:
                    list = productDAO.findProductsEntities();
                    break;
            }
        }

        request.setAttribute("productList", list);
        request.getRequestDispatcher("/WEB-INF/manager/products/list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}