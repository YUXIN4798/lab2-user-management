package com.tianshi.servlet;

import com.tianshi.Dao.AccountDao;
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
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/showAccount")
public class showAccountServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        try {
            SqlSession sqlSession = LabUtils.getSqlSession();
            AccountDao accountDao = sqlSession.getMapper(AccountDao.class);

            User userLogin = (User) req.getSession().getAttribute("userLogin");

            List<Account> account = accountDao.selectMyAccount(userLogin.getId());

            if (account != null){
                req.setAttribute("accountList",account);
                req.getRequestDispatcher("/accountList.jsp").forward(req,resp);
            }
        }
        finally {
            LabUtils.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        super.doPost(req, resp);
    }
}
