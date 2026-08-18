package com.tianshi.servlet;

import cn.hutool.extra.tokenizer.engine.mynlp.MynlpEngine;
import cn.hutool.poi.excel.ExcelUtil;
import cn.hutool.poi.excel.ExcelWriter;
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
import java.io.OutputStream;
import java.net.URLEncoder;
import java.util.List;

@WebServlet("/exportUser")
public class UserExportServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            SqlSession sqlSession = LabUtils.getSqlSession();
            UserDao userDao = sqlSession.getMapper(UserDao.class);
            List<User> allUser = userDao.selectUserAll();
            //浏览器核心响应头
            resp.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
            resp.setCharacterEncoding("UTF-8");

            //中文文件名编码
            String fileName = URLEncoder.encode("用户信息表.xlsx","UTF-8");
            resp.setHeader("Content-Disposition","attachment;filename=" + fileName);

            //导出Excel到浏览器输出流，自动关流
            ExcelWriter writer = ExcelUtil.getWriter(true);
            OutputStream out = resp.getOutputStream();

            //设置别名，依赖User的getxxx
            writer.addHeaderAlias("id","编号");
            writer.addHeaderAlias("username","用户名");
            writer.addHeaderAlias("password","密码");
            writer.addHeaderAlias("balance","余额");

            //隐藏原生列
            writer.setOnlyAlias(true);

            //4列数据 合并0-2作为大标题
            writer.merge(3,"用户信息表");
            writer.write(allUser,true);

            //推送给浏览器触发下载
            writer.flush(out);
        }
        finally {
            LabUtils.close();
        }
    }
}
