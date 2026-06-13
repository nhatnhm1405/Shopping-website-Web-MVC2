package controller.manager;

import business.OrdersJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Orders;

@WebServlet(name = "ManagerUpdateStatusController", urlPatterns = {"/manager/orders/update-status"})
public class ManagerUpdateStatusController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String orderId = request.getParameter("orderId");
            int status = Integer.parseInt(request.getParameter("status"));

            if (!(status == 0 || status == 1 || status == 2 || status == 3 || status == -1)) {
                response.sendRedirect(request.getContextPath() + "/manager/orders");
                return;
            }

            OrdersJpaController dao = new OrdersJpaController();
            Orders order = dao.findOrders(orderId);

            if (order == null) {
                response.sendRedirect(request.getContextPath() + "/manager/orders");
                return;
            }

            order.setOrdState(status);

            if (status == 3 && order.getDeliveredDate() == null) {
                order.setDeliveredDate(new Date());
            }

            if (status != 3) {
                order.setDeliveredDate(null);
            }

            dao.edit(order);

            response.sendRedirect(request.getContextPath() + "/manager/orders/details?orderId=" + orderId);

        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/manager/orders");
        }
    }
}
