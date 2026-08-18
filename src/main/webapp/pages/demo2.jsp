<%--
  Created by IntelliJ IDEA.
  User: YUXIN
  Date: 2026/6/4
  Time: 9:10
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>JSP脚本元素</title>
</head>
<body>
<%--JSP声明脚本，定义成员变量和方法，编译属于Servlet成员变量，全局只初始化一次--%>
    <%!
        //声明变量和方法
        //统计访问次数和成员变量
        int count = 0;
        //synchronized 枷锁防并发计数出错
        public synchronized void addCount(){
            count++;
        }
    %>

<%--JSP脚本片段,每次访问页面都会执行--%>
    <%addCount();%>

    <h1>页面访问次数：<%=count%></h1>
</body>
</html>
