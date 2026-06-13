package controller.admin;

import business.AccountsJpaController;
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
import model.Accounts;

@WebServlet(name = "AdminUpdateAccountController", urlPatterns = {"/admin/accounts/update"})
public class AdminUpdateAccountController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String account = request.getParameter("account");
        Accounts a = new AccountsJpaController().findAccounts(account);
        request.setAttribute("form", "update");
        request.setAttribute("accountUpdate", a);
        request.getRequestDispatcher("/WEB-INF/admin/accounts/form.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setCharacterEncoding("UTF-8");

            String account = request.getParameter("account");
            String pass = request.getParameter("pass");
            String lastName = request.getParameter("lastName");
            String firstName = request.getParameter("firstName");
            String birthdayStr = request.getParameter("birthday");
            String phone = request.getParameter("phone");

            Date birthday = null;
            if (birthdayStr != null && !birthdayStr.trim().isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                sdf.setLenient(false);
                birthday = sdf.parse(birthdayStr);
            }

            boolean gender = Boolean.parseBoolean(request.getParameter("gender"));
            boolean isUse = Boolean.parseBoolean(request.getParameter("isUse"));
            int role = Integer.parseInt(request.getParameter("roleInSystem"));

            AccountsJpaController dao = new AccountsJpaController();

            Accounts a = dao.findAccounts(account);
            a.setAccount(account);
            a.setPass(pass);
            a.setLastName(lastName);
            a.setFirstName(firstName);
            a.setBirthday(birthday);
            a.setGender(gender);
            a.setPhone(phone);
            a.setIsUse(isUse);
            a.setRoleInSystem(role);

            dao.edit(a);
            response.sendRedirect(request.getContextPath() + "/admin/accounts");

        } catch (Exception ex) {
            Logger.getLogger(AdminUpdateAccountController.class.getName()).log(Level.SEVERE, null, ex);
            request.setAttribute("err", "Update account failed!");
            request.getRequestDispatcher("/WEB-INF/admin/accounts/form.jsp").forward(request, response);
        }
    }
}
