<%--
  Created by IntelliJ IDEA.
  User: YUXIN
  Date: 2026/6/4
  Time: 11:41
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
    page域 <%= pageContext.getAttribute("a")%>
    request域 <%= request.getAttribute("b")%>
    session域 <%= session.getAttribute("c")%>
    application域 <%= application.getAttribute("d")%>
</body>
</html>
