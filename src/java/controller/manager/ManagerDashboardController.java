package controller.manager;

import business.AccountsJpaController;
import business.CategoriesJpaController;
import business.OrdersJpaController;
import business.ProductsJpaController;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Accounts;

@WebServlet(name = "ManagerDashboardController", urlPatterns = {"/manager/dashboard"})
public class ManagerDashboardController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        AccountsJpaController accountJpa = new AccountsJpaController();
        CategoriesJpaController categoryJpa = new CategoriesJpaController();
        ProductsJpaController productJpa = new ProductsJpaController();
        OrdersJpaController orderJpa = new OrdersJpaController();

        request.setAttribute("totalAccounts", accountJpa.getAccountsCount());
        request.setAttribute("totalCategories", categoryJpa.getCategoriesCount());
        request.setAttribute("totalProducts", productJpa.getProductsCount());
        request.setAttribute("totalOrders", orderJpa.getOrdersCount());

        Map<String, String> onlineUsers =
                (Map<String, String>) getServletContext().getAttribute("onlineUsers");

        List<Accounts> onlineList = new ArrayList<>();

        if (onlineUsers != null) {
            for (String account : onlineUsers.keySet()) {
                Accounts a = accountJpa.findAccounts(account);
                if (a != null) {
                    onlineList.add(a);
                }
            }
        }

        request.setAttribute("onlineCount", onlineList.size());
        request.setAttribute("onlineList", onlineList);

        request.getRequestDispatcher("/WEB-INF/manager/dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}