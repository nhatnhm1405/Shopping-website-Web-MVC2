package controller.auth;

import business.AccountsJpaController;
import java.io.IOException;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Accounts;

@WebServlet(name = "LoginController", urlPatterns = {"/login"})
public class LoginController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String account = request.getParameter("acc");
        String password = request.getParameter("pwd");

        if (account == null || account.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {
            request.setAttribute("err", "Account or password cannot be empty");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        Accounts a = new AccountsJpaController().loginSuccess(account, password);

        if (a == null) {
            request.setAttribute("err", "User or pass are incorrect!");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        Map<String, String> onlineUsers = (Map<String, String>) getServletContext().getAttribute("onlineUsers");

        if (onlineUsers != null) {
            String oldSessionId = onlineUsers.get(account);

            if (oldSessionId != null) {
                request.setAttribute("err", "This account is already logged in on another device/browser!");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
                return;
            }
        }

        HttpSession session = request.getSession(true);
        session.setAttribute("info", a);

        if (onlineUsers != null) {
            onlineUsers.put(account, session.getId());
        }

        response.sendRedirect(request.getContextPath() + "/home.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}