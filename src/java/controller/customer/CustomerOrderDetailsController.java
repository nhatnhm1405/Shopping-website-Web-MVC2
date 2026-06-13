package controller.customer;

import business.OrdersJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Accounts;
import model.Orders;

@WebServlet(name = "CustomerOrderDetailsController", urlPatterns = {"/customer/orders/details"})
public class CustomerOrderDetailsController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Accounts acc = (session == null) ? null : (Accounts) session.getAttribute("info");

        if (acc == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String orderId = request.getParameter("orderId");

        if (orderId == null || orderId.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/customer/orders");
            return;
        }

        Orders order = new OrdersJpaController().findOrders(orderId);

        if (order == null) {
            response.sendRedirect(request.getContextPath() + "/customer/orders");
            return;
        }

        // Chỉ cho customer xem order của chính nó
        if (order.getAccount() == null || !order.getAccount().getAccount().equals(acc.getAccount())) {
            request.getRequestDispatcher("/WEB-INF/error/error403.jsp").forward(request, response);
            return;
        }

        request.setAttribute("order", order);
        request.getRequestDispatcher("/WEB-INF/customer/orders/details.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
