package controller.admin;

import business.AccountsJpaController;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Accounts;

@WebServlet(name = "AdminSearchAccountController", urlPatterns = {"/admin/accounts/search"})
public class AdminSearchAccountController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        List<Accounts> list = new AccountsJpaController().searchAccounts(keyword);
        request.setAttribute("accountList", list);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("/WEB-INF/admin/accounts/list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
