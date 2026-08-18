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

@WebServlet("/toEditUser")
public class ToEditUserServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Integer userId = null;
            String userIdStr = req.getParameter("id");
            if (userIdStr != null && !userIdStr.trim().isEmpty()){
                userId = Integer.parseInt(userIdStr);
            }

            //根据ID查询要编辑的用户
            SqlSession session = LabUtils.getSqlSession();
            UserDao userDao = session.getMapper(UserDao.class);

            User ById = userDao.selectUserById(userId);
            System.out.println(ById);

            //将要编辑的用户存入域
            req.setAttribute("user",ById);

            //转发
            req.getRequestDispatcher("editUser.jsp").forward(req,resp);
        } finally {
            LabUtils.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        super.doPost(req, resp);
    }
}
