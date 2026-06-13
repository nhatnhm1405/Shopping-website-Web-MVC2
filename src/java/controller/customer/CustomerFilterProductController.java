package controller.customer;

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

@WebServlet(name="CustomerFilterProductController", urlPatterns={"/productportfolio/filter"})
public class CustomerFilterProductController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String filter = request.getParameter("filter");
        ProductsJpaController productDAO = new ProductsJpaController();
        List<Products> list;

        if (filter == null || filter.trim().isEmpty()) {
            list = productDAO.findProductsEntities();
        } else {
            switch (filter) {
                case "isDiscount":
                    list = productDAO.filterDiscountProducts();
                    break;
                case "lowIncome":
                    list = productDAO.filterLowPriceProducts();
                    break;
                case "mediumIncome":
                    list = productDAO.filterMediumPriceProducts();
                    break;
                case "highIncome":
                    list = productDAO.filterHighPriceProducts();
                    break;
                default:
                    list = productDAO.findProductsEntities();
                    break;
            }
        }

        request.setAttribute("productList", list);
        request.getRequestDispatcher("/product_portfolio.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}