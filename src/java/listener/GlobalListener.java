package listener;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

public class GlobalListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        Map<String, String> onlineUsers = new ConcurrentHashMap<>();
        sce.getServletContext().setAttribute("onlineUsers", onlineUsers);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
}