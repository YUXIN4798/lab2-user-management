<%--
  Created by IntelliJ IDEA.
  User: YUXIN
  Date: 2026/6/4
  Time: 11:08
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<%--response 响应隐含对象演示--%>
    <h2>通过response.getWriter()获取输出流,输出内容</h2>
    <%
    response.getWriter().write("response响应隐含对象演示");
    %>

    <h2>通过response 设置cookie</h2>
    <%
    Cookie cookie = new Cookie("username","admin");
    response.addCookie(cookie);
    %>

    <h2>通过response请求重定向</h2>
    <%
    response.sendRedirect("demo1.jsp");
    %>
</body>
</html>
