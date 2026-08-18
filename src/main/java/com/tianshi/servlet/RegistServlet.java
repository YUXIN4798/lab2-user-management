package com.tianshi.servlet;

import com.tianshi.Service.UserServiceImpl;
import com.tianshi.Utils.LabUtils;
import com.tianshi.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/regist")
public class RegistServlet extends HttpServlet {
    private UserServiceImpl userService = new UserServiceImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //设置请求和响应的编码
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        try {
            //获取注册表单的请求参数
            String username = req.getParameter("username");
            String password = req.getParameter("password");
            String repassword = req.getParameter("repassword");
            String code = req.getParameter("inputCode");

            //校验参数非空
            if (username == null || username.trim().isEmpty()
                    || password == null || password.trim().isEmpty()
                    || repassword == null || repassword.trim().isEmpty()) {
                req.setAttribute("msg","用户名/密码不能为空！");
                req.getRequestDispatcher("/regist.jsp").forward(req,resp);
                return;
            }

            //校验两次密码是否一致
            if (!password.equals(repassword)) {
                req.setAttribute("msg","两次密码不一致！");
                req.getRequestDispatcher("/regist.jsp").forward(req,resp);
                return;
            }

            //查找用户名是否已存在
            User u = userService.selectUser(username);
            if (u != null){
                req.setAttribute("msg","用户名已经存在，请重新注册！");
                req.getRequestDispatcher("/regist.jsp").forward(req,resp);
                return;
            }

            //获取验证码
            HttpSession session = req.getSession();
            String captchaCode = (String) session.getAttribute("captchaCode");

            //验证码校验
            if (captchaCode == null || !captchaCode.equals(code)){
                req.setAttribute("msg","验证码错误！");
                req.getRequestDispatcher("/regist.jsp").forward(req,resp);
                return;
            }

            // 注册用户（原子操作：user + account 同一事务）
            User user = new User();
            user.setUsername(username);
            user.setPassword(password);
            int i = userService.registerUser(user);

            if (i > 0) {
                // 注册成功，跳转登录页
                resp.sendRedirect(req.getContextPath() + "/login.jsp");
            }
            else if (i == -1) {
                req.setAttribute("msg","用户名已经存在，请重新注册！");
                req.getRequestDispatcher("/regist.jsp").forward(req,resp);
            }
            else {
                req.setAttribute("msg","Error！注册失败");
                req.getRequestDispatcher("/regist.jsp").forward(req,resp);
            }

            session.removeAttribute("captchaCode");
        }
        finally {
            LabUtils.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //直接转发
        req.getRequestDispatcher("/regist.jsp").forward(req, resp);
    }
}
