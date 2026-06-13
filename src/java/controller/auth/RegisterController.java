package controller.auth;

import business.AccountsJpaController;
import business.exceptions.PreexistingEntityException;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Accounts;

@WebServlet(name = "RegisterController", urlPatterns = {"/register"})
public class RegisterController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String acc = request.getParameter("acc");
        String pwd = request.getParameter("pwd");
        String confirmPwd = request.getParameter("confirmPwd");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String phone = request.getParameter("phone");

        acc = (acc == null) ? "" : acc.trim();
        pwd = (pwd == null) ? "" : pwd.trim();
        confirmPwd = (confirmPwd == null) ? "" : confirmPwd.trim();
        firstName = (firstName == null) ? "" : firstName.trim();
        lastName = (lastName == null) ? "" : lastName.trim();
        phone = (phone == null) ? "" : phone.trim();

        if (acc.isEmpty() || pwd.isEmpty() || confirmPwd.isEmpty()
                || firstName.isEmpty() || lastName.isEmpty()) {
            request.setAttribute("err", "Please fill in all required fields.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        if (!pwd.equals(confirmPwd)) {
            request.setAttribute("err", "Confirm password does not match.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        try {
            AccountsJpaController accountDAO = new AccountsJpaController();

            Accounts existed = accountDAO.findAccounts(acc);
            if (existed != null) {
                request.setAttribute("err", "Account already exists.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }

            Accounts a = new Accounts();
            a.setAccount(acc);
            a.setPass(pwd);
            a.setFirstName(firstName);
            a.setLastName(lastName);
            a.setPhone(phone);

            // customer
            a.setRoleInSystem(3);

            // active
            a.setIsUse(true);

            accountDAO.create(a);

            response.sendRedirect(request.getContextPath() + "/login.jsp?message=Register successfully!");

        } catch (PreexistingEntityException ex) {
            request.setAttribute("err", "Account already exists.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        } catch (Exception ex) {
            ex.printStackTrace();
            request.setAttribute("err", "Register failed.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}
