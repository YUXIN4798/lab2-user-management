package com.tianshi.servlet;

import com.tianshi.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("userLogin");

        if (user == null){
            //resp.sendRedirect(req.getContextPath() + "/login.jsp");
            req.setAttribute("msg","用户未登录！");
            req.getRequestDispatcher("/login.jsp").forward(req,resp);
        }
        else {
            //销毁session
            session.invalidate();
            req.setAttribute("msg","用户已退出登录！");
            req.getRequestDispatcher("/login.jsp").forward(req,resp);
        }
    }
}
