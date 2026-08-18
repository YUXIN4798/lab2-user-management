<%--
  Created by IntelliJ IDEA.
  User: YUXIN
  Date: 2026/6/4
  Time: 10:57
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<%--演示request隐含对象--%>
    <h2>request.getContestPath</h2>
    <hr>
    <p>获取当前请求的context路径</p>
    <p>当前请求的context路径为:<%=request.getContextPath()%></p>

    <h2> request.getRequestURI()</h2>
    <p>获取当前请求的URI</p>
    <p>当前请求的URI为:<%=request.getRequestURI()%></p>

    <hr>
    <h2>request.getRequestURL</h2>
    <p>获取当前请求的URL</p>
    <p>当前请求的URL为:<%=request.getRequestURL()%></p>

    <h2>request.getParameter(String name)</h2>
    <p>获取当前请求的查询字符串参数</p>
    <p>当前参数name的值</p>
    <p>当前请求查询参数字符串name的值为:<%=request.getParameter("name")%></p>
</body>
</html>
