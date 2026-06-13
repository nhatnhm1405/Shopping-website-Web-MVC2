package filter;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Accounts;

@WebFilter(filterName = "RoleFilter", urlPatterns = {"/*"})
public class RoleFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String uri = req.getRequestURI();
        String contextPath = req.getContextPath();
        String path = uri.substring(contextPath.length());

        HttpSession session = req.getSession(false);
        Accounts acc = (session == null) ? null : (Accounts) session.getAttribute("info");

        int role = 0;
        if (acc != null) {
            role = acc.getRoleInSystem();
        }

        if (isPublicResource(path)) {
            chain.doFilter(request, response);
            return;
        }

        if (path.startsWith("/admin/")) {
            if (role != 1) {
                req.getRequestDispatcher("/WEB-INF/error/error403.jsp").forward(req, res);
                return;
            }
        }

        if (path.startsWith("/manager/")) {
            if (role != 1 && role != 2) {
                req.getRequestDispatcher("/WEB-INF/error/error403.jsp").forward(req, res);
                return;
            }
        }

        if (path.startsWith("/customer/")) {
            if (role != 3) {
                res.sendRedirect(contextPath + "/login.jsp");
                return;
            }
        }

        chain.doFilter(request, response);
    }

    private boolean isPublicResource(String path) {
        return path.equals("/")
                || path.equals("/home.jsp")
                || path.equals("/login.jsp")
                || path.equals("/register.jsp")
                || path.equals("/error403.jsp")
                || path.equals("/error404.jsp")
                || path.equals("/product_portfolio.jsp")
                || path.equals("/product_details.jsp")
                || path.startsWith("/login")
                || path.startsWith("/logout")
                || path.startsWith("/register")
                || path.contains("/productportfolio")
                || path.startsWith("/css/")
                || path.startsWith("/js/")
                || path.startsWith("/images/");
    }

    @Override
    public void destroy() {
    }
}
