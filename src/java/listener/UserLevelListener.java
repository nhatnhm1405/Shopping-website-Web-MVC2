package listener;

import java.util.Map;
import javax.servlet.ServletContext;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;
import model.Accounts;

public class UserLevelListener implements HttpSessionListener {

    @Override
    public void sessionCreated(HttpSessionEvent se) {
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        ServletContext sc = se.getSession().getServletContext();
        Map<String, Accounts> onlineUsers = (Map<String, Accounts>) sc.getAttribute("onlineUsers");
        if (onlineUsers != null) {
            onlineUsers.remove(se.getSession().getId());
        }
    }
}
