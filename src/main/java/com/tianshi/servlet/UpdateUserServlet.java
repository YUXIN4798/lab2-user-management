package com.tianshi.servlet;

import com.tianshi.Dao.UserDao;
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

@WebServlet("/updateUser")
public class UpdateUserServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            //获取表单参数
            Integer id = Integer.parseInt(req.getParameter("id"));
            String username = req.getParameter("username");
            String password = req.getParameter("password");
            Double balance = Double.parseDouble(req.getParameter("balance"));
            //封装实体
            User u = new User();
            u.setId(id);
            u.setUsername(username);
            u.setPassword(password);

            Account a = new Account();
            a.setBalance(balance);
            u.setAccount(a);
            u.setBalance(a.getBalance());

            SqlSession sqlSession = LabUtils.getSqlSession();
            UserDao mapper = sqlSession.getMapper(UserDao.class);
            int i = mapper.updateUser(u);
            sqlSession.commit();
            resp.sendRedirect(req.getContextPath() + "/showUsers");
        } finally {
            LabUtils.close();
        }
    }
}