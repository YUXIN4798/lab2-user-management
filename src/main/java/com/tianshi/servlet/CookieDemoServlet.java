package com.tianshi.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;

@WebServlet("/cookieDemo")
public class CookieDemoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        String name =  "予心";
        String name1 = URLEncoder.encode(name,"UTF-8");

        Cookie cookie = new Cookie("username",name1);

        cookie.setMaxAge(60 * 1);
        resp.addCookie(cookie);

        resp.getWriter().write("Cookie已经成功发送到浏览器!");
    }
}
