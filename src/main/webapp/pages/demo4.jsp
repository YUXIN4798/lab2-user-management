<%--
  Created by IntelliJ IDEA.
  User: YUXIN
  Date: 2026/6/4
  Time: 9:57
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>demo4</title>
</head>
<body>
    <%! boolean flag = false; %>
    <% if (flag) {%>
            <jsp:include page="header.jsp"></jsp:include>
    <% } else { %>
            <jsp:include page="demo1.jsp"></jsp:include>
    <% } %>

<%--转发到index.jsp--%>
    <jsp:forward page="/testDemo">
        <jsp:param name="userId" value="123"/>
    </jsp:forward>
</body>
</html>
