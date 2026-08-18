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
import java.io.IOException;

@WebServlet("/updateOwnInfo")
public class UpdateOwnInfoServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Integer id = Integer.parseInt(req.getParameter("id"));
            String username = req.getParameter("username");
            String password = req.getParameter("password");

            User u = new User();
            u.setId(id);
            u.setUsername(username);
            u.setPassword(password);

            SqlSession sqlSession = LabUtils.getSqlSession();
            UserDao mapper = sqlSession.getMapper(UserDao.class);
            mapper.updateOwnInfo(u);
            sqlSession.commit();

            resp.sendRedirect(req.getContextPath() + "/showAccount");
        } finally {
            LabUtils.close();
        }
    }
}
