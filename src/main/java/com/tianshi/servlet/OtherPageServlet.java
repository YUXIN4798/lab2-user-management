package com.tianshi.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLDecoder;
import java.net.URLEncoder;

@WebServlet("/otherPageServlet")
public class OtherPageServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        Cookie[] cookies = req.getCookies();

        if (cookies != null){
            for (Cookie cookie : cookies) {
                if("username".equals(cookie.getName())){
                    String deconame = URLDecoder.decode(cookie.getValue(),"UTF-8");
                    //String username = cookie.getValue();
                    System.out.println(deconame);
                    resp.getWriter().write("欢迎回来" + deconame);
                    return;
                }
            }
        }

        resp.getWriter().write("您是第一次访问！");
    }
}
