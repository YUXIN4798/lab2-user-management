<%--
  Created by IntelliJ IDEA.
  User: YUXIN
  Date: 2026/6/4
  Time: 11:35
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
    <%
        pageContext.setAttribute("a","pageValue");
        request.setAttribute("b","requestValue");
        session.setAttribute("c","sessionValue");
        application.setAttribute("d","applicationValue");
    %>

    <%= pageContext.getAttribute("a")%>
    <%= request.getAttribute("b")%>
    <%response.sendRedirect("get.jsp");%>
</body>
</html>
