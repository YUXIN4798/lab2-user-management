package com.tianshi.servlet;

import com.tianshi.Dao.UserDao;
import com.tianshi.Utils.LabUtils;
import org.apache.ibatis.session.SqlSession;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/delete")
public class DeleteUserServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        try {
            SqlSession session = LabUtils.getSqlSession();
            UserDao userDao = session.getMapper(UserDao.class);

            // 获取前端传递过来的ID
            Integer id =Integer.parseInt(req.getParameter("id"));

            int i = userDao.deleteUser(id);
            if (i != 0){
                session.commit();
                resp.sendRedirect("showUsers");
            }
            else {
                resp.getWriter().write("删除失败！");
            }
        }
        catch (Exception e) {
            e.printStackTrace();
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
