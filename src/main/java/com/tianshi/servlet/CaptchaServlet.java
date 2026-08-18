package com.tianshi.servlet;

import cn.hutool.captcha.CaptchaUtil;
import cn.hutool.captcha.LineCaptcha;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/captcha")
public class CaptchaServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //随机验证码
        LineCaptcha lineCaptcha = CaptchaUtil.createLineCaptcha(200,40,4,4);
        String code = lineCaptcha.getCode();

        //验证码存入session
        HttpSession session = req.getSession();
        session.setAttribute("captchaCode",code);
        System.out.println(code);

        //图片直接输出到浏览器
        resp.setContentType("image/png");
        lineCaptcha.write(resp.getOutputStream());
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

    }
}
