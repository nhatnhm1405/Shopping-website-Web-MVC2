package controller.customer;

import business.ProductsJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.LinkedHashMap;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.CartItem;
import model.Products;

@WebServlet(name = "CustomerAddToCartController", urlPatterns = {"/customer/cart/add"})
public class CustomerAddToCartController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String productId = request.getParameter("productId");
        String qtyRaw = request.getParameter("qty");
        String buyNow = request.getParameter("buyNow");

        int qty = 1;
        try {
            qty = Integer.parseInt(qtyRaw);
            if (qty <= 0) {
                qty = 1;
            }
        } catch (Exception e) {
            qty = 1;
        }

        Products product = new ProductsJpaController().findProducts(productId);

        if (product == null || !product.getIsActive()) {
            response.sendRedirect(request.getContextPath() + "/error404.jsp");
            return;
        }

        if (product.getQuantity() <= 0) {
            HttpSession session = request.getSession();
            session.setAttribute("msg", "Product is out of stock.");
            response.sendRedirect(request.getContextPath() + "/customer/details?productId=" + productId);
            return;
        }

        //
        HttpSession session = request.getSession();
        Map<String, CartItem> cart = (Map<String, CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new LinkedHashMap<>();
        }

        if (cart.containsKey(productId)) {
            CartItem item = cart.get(productId);
            int newQty = item.getQuantity() + qty;

            if (newQty > product.getQuantity()) {
                newQty = product.getQuantity();
            }

            item.setQuantity(newQty);
            cart.put(productId, item);
        } else {
            if (qty > product.getQuantity()) {
                qty = product.getQuantity();
            }
            cart.put(productId, new CartItem(product, qty));
        }   

        session.setAttribute("cart", cart);
        session.setAttribute("msg", "Added to cart successfully.");

        if ("true".equals(buyNow)) {
            response.sendRedirect(request.getContextPath() + "/customer/cart");
        } else {
            response.sendRedirect(request.getContextPath() + "/customer/details?productId=" + productId);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
