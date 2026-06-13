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

@WebServlet(name = "AdminCreateAccountController", urlPatterns = {"/admin/accounts/create"})
public class AdminCreateAccountController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("form", "create");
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

            Accounts a = new Accounts();
            a.setAccount(account);
            a.setPass(pass);
            a.setLastName(lastName);
            a.setFirstName(firstName);
            a.setBirthday(birthday);
            a.setGender(gender);
            a.setPhone(phone);
            a.setIsUse(isUse);
            a.setRoleInSystem(role);

            new AccountsJpaController().create(a);
            response.sendRedirect(request.getContextPath() + "/admin/accounts");

        } catch (Exception ex) {
            Logger.getLogger(AdminCreateAccountController.class.getName()).log(Level.SEVERE, null, ex);
            request.setAttribute("err", "Create account failed!");
            request.getRequestDispatcher("/WEB-INF/admin/accounts/form.jsp").forward(request, response);
        }
    }
}
