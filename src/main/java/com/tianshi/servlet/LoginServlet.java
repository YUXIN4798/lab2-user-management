package com.tianshi.servlet;

import com.tianshi.Service.UserServiceImpl;
import com.tianshi.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    UserServiceImpl userService = new UserServiceImpl();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //设置请求和响应的编码
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        try {
            //获取注册表单的请求参数
            String username = req.getParameter("username");
            String password = req.getParameter("password");
            String code = req.getParameter("inputCode");

            //校验参数非空
            if (username == null || username.trim().isEmpty()
                    || password == null || password.trim().isEmpty()) {
                req.setAttribute("msg","用户名/密码不能为空！");
                req.getRequestDispatcher("/login.jsp").forward(req,resp);
                return;
            }

            //查找用户
            User user = userService.selectUser(username);

            //获取验证码
            HttpSession session = req.getSession();
            String captchaCode = (String) session.getAttribute("captchaCode");

            //验证
            if (user == null || user.getUsername().isEmpty()) {
                req.setAttribute("msg","用户名不存在！");
                req.getRequestDispatcher("/login.jsp").forward(req,resp);
                return;
            }

            if (!user.getPassword().equals(password)) {
                req.setAttribute("msg","密码错误！");
                req.getRequestDispatcher("/login.jsp").forward(req,resp);
                return;
            }

            if (captchaCode == null || !captchaCode.equals(code)){
                req.setAttribute("msg","验证码错误！");
                req.getRequestDispatcher("/login.jsp").forward(req,resp);
                return;
            }

            // 登录成功
            //将用户信息存入session
            req.getSession().setAttribute("userLogin",user);
            if (user != null && user.getUsername().equals("admin")){
                resp.sendRedirect("index.jsp");
            }
            else {
                resp.sendRedirect("index_User.jsp");
            }

            session.removeAttribute("captchaCode");
        } finally {
            com.tianshi.Utils.LabUtils.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req,resp);
    }
}
