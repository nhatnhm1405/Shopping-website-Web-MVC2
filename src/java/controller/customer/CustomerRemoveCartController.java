package controller.customer;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.CartItem;

@WebServlet(name="CustomerRemoveCartController", urlPatterns={"/customer/cart/remove"})
public class CustomerRemoveCartController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String productId = request.getParameter("productId");

        HttpSession session = request.getSession(false);
        if (session != null) {
            Map<String, CartItem> cart = (Map<String, CartItem>) session.getAttribute("cart");
            if (cart != null && productId != null) {
                cart.remove(productId);
                session.setAttribute("cart", cart);
                session.setAttribute("msg", "Item removed from cart.");
            }
        }
        response.sendRedirect(request.getContextPath() + "/customer/cart");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}