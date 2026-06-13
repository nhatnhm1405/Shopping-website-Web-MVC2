package controller.customer;

import business.OrdersJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Accounts;
import model.Orders;

@WebServlet(name="CustomerOrdersListController", urlPatterns={"/customer/orders"})
public class CustomerOrdersListController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Accounts acc = (session == null) ? null : (Accounts) session.getAttribute("info");

        if (acc == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        List<Orders> orderList = new OrdersJpaController().findOrdersByAccount(acc.getAccount());

        request.setAttribute("orderList", orderList);
        request.getRequestDispatcher("/WEB-INF/customer/orders/list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}