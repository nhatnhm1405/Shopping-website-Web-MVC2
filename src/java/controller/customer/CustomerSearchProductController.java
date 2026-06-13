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

@WebServlet(name = "CustomerSearchProductController", urlPatterns = {"/productportfolio/search"})
public class CustomerSearchProductController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");

        List<Products> list = new ProductsJpaController().searchProducts(keyword);

        request.setAttribute("productList", list);
        request.setAttribute("keyword", keyword);

        request.getRequestDispatcher("/product_portfolio.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
