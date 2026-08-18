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

@WebServlet("/toEditOwnInfo")
public class ToEditOwnInfoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Integer userId = null;
            String userIdStr = req.getParameter("id");
            if (userIdStr != null && !userIdStr.trim().isEmpty()) {
                userId = Integer.parseInt(userIdStr);
            }

            SqlSession session = LabUtils.getSqlSession();
            UserDao userDao = session.getMapper(UserDao.class);

            User user = userDao.selectUserById(userId);

            req.setAttribute("editUser", user);

            req.getRequestDispatcher("editOwnInfo.jsp").forward(req, resp);
        } finally {
            LabUtils.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        super.doPost(req, resp);
    }
}
