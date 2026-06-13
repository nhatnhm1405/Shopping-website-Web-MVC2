package controller.manager;

import business.CategoriesJpaController;
import business.ProductsJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Accounts;
import model.Categories;
import model.Products;

@WebServlet(name = "ManagerUpdateProductController", urlPatterns = {"/manager/products/update"})
public class ManagerUpdateProductController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String productId = request.getParameter("productId");
        Products p = new ProductsJpaController().findProducts(productId);
        request.setAttribute("form", "update");
        request.setAttribute("productUpdate", p);
        request.setAttribute("categoryList", new CategoriesJpaController().findCategoriesEntities());
        request.getRequestDispatcher("/WEB-INF/manager/products/form.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String productId = request.getParameter("productId");
            String productName = request.getParameter("productName");
            String productImage = request.getParameter("productImage");
            String brief = request.getParameter("brief");
            String postedDateStr = request.getParameter("postedDate");
            String typeIdStr = request.getParameter("typeId");
            String unit = request.getParameter("unit");
            int price = Integer.parseInt(request.getParameter("price"));
            int discount = Integer.parseInt(request.getParameter("discount"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            boolean isActive = Boolean.parseBoolean(request.getParameter("isActive"));

            Date postedDate = null;
            if (postedDateStr != null && !postedDateStr.trim().isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                sdf.setLenient(false);
                postedDate = sdf.parse(postedDateStr);
            }

            ProductsJpaController productDao = new ProductsJpaController();
            CategoriesJpaController categoryDao = new CategoriesJpaController();

            Products p = productDao.findProducts(productId);

            if (p == null) {
                request.setAttribute("err", "Product does not exist!");
                request.setAttribute("categoryList", categoryDao.findCategoriesEntities());
                request.getRequestDispatcher("/WEB-INF/manager/products/form.jsp").forward(request, response);
                return;
            }

            Categories c = categoryDao.findCategories(Integer.parseInt(typeIdStr));
            if (c == null) {
                request.setAttribute("err", "Invalid category!");
                request.setAttribute("productUpdate", p);
                request.setAttribute("categoryList", categoryDao.findCategoriesEntities());
                request.getRequestDispatcher("/WEB-INF/manager/products/form.jsp").forward(request, response);
                return;
            }

            HttpSession session = request.getSession(false);
            Accounts acc = (session == null) ? null : (Accounts) session.getAttribute("info");
            if (acc == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            p.setProductName(productName);
            p.setProductImage(productImage);
            p.setBrief(brief);
            p.setPostedDate(postedDate);
            p.setTypeId(c);
            p.setAccount(acc);
            p.setUnit(unit);
            p.setPrice(price);
            p.setDiscount(discount);
            p.setQuantity(quantity);
            p.setIsActive(isActive);

            productDao.edit(p);

            response.sendRedirect(request.getContextPath() + "/manager/products/details?productId=" + productId);
        } catch (Exception ex) {
            Logger.getLogger(ManagerUpdateProductController.class.getName()).log(Level.SEVERE, null, ex);
            request.setAttribute("err", "Update product failed!");
            request.getRequestDispatcher("/WEB-INF/manager/products/form.jsp").forward(request, response);
        }
    }
}
