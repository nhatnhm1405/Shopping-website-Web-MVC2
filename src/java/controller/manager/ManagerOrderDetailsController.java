package controller.manager;

import business.OrdersJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Orders;

@WebServlet(name = "ManagerOrderDetailsController", urlPatterns = {"/manager/orders/details"})
public class ManagerOrderDetailsController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String orderId = request.getParameter("orderId");

        if (orderId == null || orderId.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/manager/orders");
            return;
        }

        Orders order = new OrdersJpaController().findOrders(orderId);

        if (order == null) {
            response.sendRedirect(request.getContextPath() + "/manager/orders");
            return;
        }

        request.setAttribute("order", order);
        request.getRequestDispatcher("/WEB-INF/manager/orders/details.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
