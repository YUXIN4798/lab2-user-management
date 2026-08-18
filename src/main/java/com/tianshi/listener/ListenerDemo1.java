package com.tianshi.listener;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import java.util.Date;

@WebListener
public class ListenerDemo1 implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("项目启动  监听ServletContext初始化"+new Date());
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("项目结束  监听ServletContext销毁");
    }
}
