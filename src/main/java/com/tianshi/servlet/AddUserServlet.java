package com.tianshi.servlet;

import com.tianshi.Dao.AccountDao;
import com.tianshi.Service.UserServiceImpl;
import com.tianshi.Utils.LabUtils;
import com.tianshi.entity.Account;
import com.tianshi.entity.User;
import org.apache.ibatis.session.SqlSession;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/addUser")
public class AddUserServlet extends HttpServlet {
    private UserServiceImpl userService = new UserServiceImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //设置请求和响应的编码
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        try {
            //获取添加表单的请求参数
            String username = req.getParameter("username");
            String password = req.getParameter("password");
            String balanceStr = req.getParameter("balance");

            //校验参数非空
            if (username == null || username.trim().isEmpty()
                    || password == null || password.trim().isEmpty()
                    || balanceStr == null || balanceStr.trim().isEmpty()) {
                req.setAttribute("msg","用户名/密码/余额不能为空！");
                req.getRequestDispatcher("/addUser.jsp").forward(req,resp);
                return;
            }

            //校验余额格式
            double balance;
            try {
                balance = Double.parseDouble(balanceStr);
            } catch (NumberFormatException e) {
                req.setAttribute("msg","余额格式不正确！");
                req.getRequestDispatcher("/addUser.jsp").forward(req,resp);
                return;
            }

            //查找用户名是否已存在
            User u = userService.selectUser(username);
            if (u != null){
                req.setAttribute("msg","用户名已经存在，请重新输入！");
                req.getRequestDispatcher("/addUser.jsp").forward(req,resp);
                return;
            }

            //添加user
            User user = new User();
            user.setUsername(username);
            user.setPassword(password);
            int i = userService.addUser(user);

            Integer userId = user.getId();

            //Account注册
            SqlSession sqlSession = LabUtils.getSqlSession();
            AccountDao accountDao = sqlSession.getMapper(AccountDao.class);

            Account account = new Account(null,balance,userId,null);
            int acc = accountDao.addAcount(account);
            sqlSession.commit();

            if (i > 0 && acc >0) {
                //添加成功重定向到用户列表
                resp.sendRedirect(req.getContextPath() + "/showUsers");
            }
            else {
                req.setAttribute("msg","Error！添加失败");
                req.getRequestDispatcher("/addUser.jsp").forward(req,resp);
            }
        } finally {
            LabUtils.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //直接转发
        req.getRequestDispatcher("/addUser.jsp").forward(req, resp);
    }
}
