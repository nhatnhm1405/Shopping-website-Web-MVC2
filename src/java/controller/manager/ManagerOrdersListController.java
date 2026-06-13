package controller.manager;

import business.OrdersJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Orders;

@WebServlet(name = "ManagerOrdersListController", urlPatterns = {"/manager/orders"})
public class ManagerOrdersListController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Orders> orderList = new OrdersJpaController().findOrdersEntities();

        request.setAttribute("orderList", orderList);
        request.getRequestDispatcher("/WEB-INF/manager/orders/list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
