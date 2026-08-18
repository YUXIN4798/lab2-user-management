package com.tianshi.servlet;

import cn.hutool.poi.excel.ExcelUtil;
import cn.hutool.poi.excel.ExcelWriter;
import com.tianshi.Dao.AccountDao;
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
import java.io.OutputStream;
import java.net.URLEncoder;
import java.util.Arrays;
import java.util.List;

@WebServlet("/exportAccount")
public class AccountExportServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            SqlSession sqlSession = LabUtils.getSqlSession();
            AccountDao accountDao = sqlSession.getMapper(AccountDao.class);

            User userLogin = (User) req.getSession().getAttribute("userLogin");
            List<Account> accountList = accountDao.selectMyAccount(userLogin.getId());
            resp.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
            resp.setCharacterEncoding("UTF-8");

            String fileName = URLEncoder.encode("个人账户信息.xlsx", "UTF-8");
            resp.setHeader("Content-Disposition", "attachment;filename=" + fileName);

            ExcelWriter writer = ExcelUtil.getWriter(true);
            OutputStream out = resp.getOutputStream();

            // 合并第0行，写大标题
            writer.merge(4, "个人账户信息表");

            // 手动写入5列表头
            writer.writeRow(Arrays.asList("账户ID", "用户ID", "用户名", "账户余额(¥)", "登录密码"), true);

            // 逐行写入数据
            for (Account account : accountList) {
                writer.writeRow(Arrays.asList(
                        account.getId(),
                        account.getUserId(),
                        account.getUser().get(0).getUsername(),
                        account.getBalance(),
                        account.getUser().get(0).getPassword()
                ));
            }

            writer.flush(out);
        } finally {
            LabUtils.close();
        }
    }
}
