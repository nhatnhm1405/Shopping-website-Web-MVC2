package controller.customer;

import business.OrderDetailsJpaController;
import business.OrdersJpaController;
import business.ProductsJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Accounts;
import model.CartItem;
import model.OrderDetails;
import model.Orders;
import model.Products;

@WebServlet(name = "CustomerCheckoutController", urlPatterns = {"/customer/checkout"})
public class CustomerCheckoutController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/customer/cart");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Accounts acc = (session == null) ? null : (Accounts) session.getAttribute("info");

        if (acc == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        Map<String, CartItem> cart = (session == null) ? null : (Map<String, CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            if (session != null) {
                session.setAttribute("msg", "Your cart is empty.");
            }
            response.sendRedirect(request.getContextPath() + "/customer/cart");
            return;
        }

        String custName = request.getParameter("custName");
        String custAddr = request.getParameter("custAddr");
        String custPhone = request.getParameter("custPhone");

        if (custName == null || custName.trim().isEmpty()
                || custAddr == null || custAddr.trim().isEmpty()
                || custPhone == null || custPhone.trim().isEmpty()) {
            session.setAttribute("msg", "Please fill in all checkout information.");
            response.sendRedirect(request.getContextPath() + "/customer/cart");
            return;
        }

        OrdersJpaController ordersDao = new OrdersJpaController();
        OrderDetailsJpaController detailsDao = new OrderDetailsJpaController();
        ProductsJpaController productsDao = new ProductsJpaController();

        try {
            for (CartItem item : cart.values()) {
                Products dbProduct = productsDao.findProducts(item.getProduct().getProductId());

                if (dbProduct == null || !dbProduct.getIsActive()) {
                    session.setAttribute("msg", "One product is unavailable.");
                    response.sendRedirect(request.getContextPath() + "/customer/cart");
                    return;
                }

                if (dbProduct.getQuantity() < item.getQuantity()) {
                    session.setAttribute("msg", "Product " + dbProduct.getProductName() + " does not have enough stock.");
                    response.sendRedirect(request.getContextPath() + "/customer/cart");
                    return;
                }
            }

            String orderId = ordersDao.getNextOrderId();

            int totalValue = 0;
            for (CartItem item : cart.values()) {
                totalValue += (int) item.getSubtotal();
            }

            Orders order = new Orders();
            order.setOrderId(orderId);
            order.setCustName(custName.trim());
            order.setCustAddr(custAddr.trim());
            order.setCustPhone(custPhone.trim());
            order.setOrderDate(new Date());
            order.setDeliveredDate(null);
            order.setTotalValue(totalValue);
            order.setOrdState(0); 
            order.setAccount(acc);

            ordersDao.create(order);

            for (CartItem item : cart.values()) {
                Products dbProduct = productsDao.findProducts(item.getProduct().getProductId());

                OrderDetails detail = new OrderDetails();
                detail.setOrderId(order);
                detail.setProductId(dbProduct);
                detail.setQuantity(item.getQuantity());
                detail.setPrice((int) dbProduct.getPrice());
                detail.setDiscount(dbProduct.getDiscount());

                detailsDao.create(detail);

                dbProduct.setQuantity(dbProduct.getQuantity() - item.getQuantity());
                productsDao.edit(dbProduct);
            }

            session.removeAttribute("cart");
            session.setAttribute("msg", "Checkout successfully.");

            response.sendRedirect(request.getContextPath() + "/customer/orders/details?orderId=" + orderId);

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", e.getMessage());
            response.sendRedirect(request.getContextPath() + "/customer/cart");
        }
    }
}
