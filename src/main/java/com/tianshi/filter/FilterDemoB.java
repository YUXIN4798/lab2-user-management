package com.tianshi.filter;

import com.tianshi.entity.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class FilterDemoB implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {

    }

    @Override
    public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse, FilterChain filterChain) throws IOException, ServletException {
        //判断登录/注册路径，当登录/注册时直接放行
        HttpServletRequest req = (HttpServletRequest) servletRequest;
        String requestURI= req.getRequestURI();

        if (requestURI.contains("login") || requestURI.contains("regist") || requestURI.contains("captcha")){
            //放行
            filterChain.doFilter(servletRequest,servletResponse);
        }
        else {
            //判断session是否存在，不存在则重定向
            HttpSession session = req.getSession();
            User user = (User) session.getAttribute("userLogin");
            if (user == null){
                HttpServletResponse resp = (HttpServletResponse) servletResponse;
                req.getSession().setAttribute("msg", "检测到用户未登录，请先登录！");
                resp.sendRedirect(req.getContextPath() + "/login.jsp");
                return;
            }
            else {
                //放行
                filterChain.doFilter(servletRequest,servletResponse);
            }
        }
    }

    @Override
    public void destroy() {

    }
}
