package com.tianshi.servlet;

import com.tianshi.Dao.UserDao;
import com.tianshi.Utils.LabUtils;
import com.tianshi.entity.User;
import org.apache.ibatis.session.SqlSession;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/showUsers")
public class ShowUserServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        SqlSession sqlSession = LabUtils.getSqlSession();
        try {
            UserDao userDao = sqlSession.getMapper(UserDao.class);

            List<User> users = userDao.selectUserAll();

            req.setAttribute("userList", users);
            req.getRequestDispatcher("/list.jsp").forward(req, resp);
        }
        finally {
            if (sqlSession != null){
                LabUtils.close();
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req,resp);
    }
}
