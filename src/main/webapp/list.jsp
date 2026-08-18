<%--
  Created by IntelliJ IDEA.
  User: YUXIN
  Date: 2026/5/25
  Time: 10:02
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户信息列表 - 用户管理系统</title>
    <style>
        :root {
            --primary-blue: #42a5f5;
            --primary-hover: #1e88e5;
            --primary-glow: rgba(66, 165, 245, 0.35);
            --text-main: #1a2332;
            --text-muted: #6b7d95;
            --table-border: rgba(237, 242, 247, 0.7);
            --table-hover: rgba(66, 165, 245, 0.04);
            --table-header: rgba(66, 165, 245, 0.06);
            --error-text: #e74c3c;
            --glass-bg: rgba(255, 255, 255, 0.72);
            --glass-border: rgba(255, 255, 255, 0.55);
            --glass-shadow: 0 8px 32px rgba(25, 118, 210, 0.12), 0 2px 8px rgba(0, 0, 0, 0.04);
            --glass-shadow-hover: 0 12px 40px rgba(25, 118, 210, 0.18), 0 4px 12px rgba(0, 0, 0, 0.06);
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "Microsoft YaHei", sans-serif;
            color: var(--text-main);
            padding: 40px 20px;
            background:
                radial-gradient(ellipse at 20% 15%, rgba(66, 165, 245, 0.10) 0%, transparent 55%),
                radial-gradient(ellipse at 80% 80%, rgba(100, 143, 255, 0.08) 0%, transparent 50%),
                radial-gradient(ellipse at 50% 50%, rgba(187, 222, 251, 0.20) 0%, transparent 65%),
                linear-gradient(160deg, #e8f0fe 0%, #d2e3fc 40%, #f0f4f8 100%);
            overflow-x: hidden;
        }

        .bg-orb {
            position: fixed; border-radius: 50%; filter: blur(80px);
            pointer-events: none; z-index: 0;
        }
        .bg-orb-1 {
            width: 420px; height: 420px; background: rgba(66, 165, 245, 0.10);
            top: -120px; right: -100px; animation: floatOrb1 14s ease-in-out infinite;
        }
        .bg-orb-2 {
            width: 300px; height: 300px; background: rgba(129, 180, 250, 0.08);
            bottom: -80px; left: -60px; animation: floatOrb2 18s ease-in-out infinite;
        }

        @keyframes floatOrb1 {
            0%, 100% { transform: translate(0, 0) scale(1); }
            33% { transform: translate(-40px, 30px) scale(1.08); }
            66% { transform: translate(20px, -20px) scale(0.94); }
        }
        @keyframes floatOrb2 {
            0%, 100% { transform: translate(0, 0) scale(1); }
            50% { transform: translate(30px, -25px) scale(1.10); }
        }

        /* 宽幅数据中心卡片 */
        .data-card {
            position: relative; z-index: 1;
            background: var(--glass-bg);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid var(--glass-border);
            width: 100%;
            max-width: 880px;
            padding: 40px;
            border-radius: 24px;
            box-shadow: var(--glass-shadow);
            animation: cardSlideUp 0.7s cubic-bezier(0.16, 1, 0.3, 1);
        }

        @keyframes cardSlideUp {
            from { opacity: 0; transform: translateY(36px) scale(0.97); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }

        /* 卡片标题区 */
        .card-header { text-align: center; margin-bottom: 30px; }
        .card-header h2 {
            font-size: 26px; font-weight: 700; color: var(--text-main);
            letter-spacing: 0.8px; margin-bottom: 8px;
        }
        .card-header p { font-size: 14px; color: var(--text-muted); letter-spacing: 0.3px; }

        /* 表格容器 */
        .table-container {
            width: 100%;
            overflow-x: auto;
            border-radius: 14px;
            border: 1px solid var(--table-border);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        th, td {
            padding: 16px 20px;
            font-size: 14px;
            border-bottom: 1px solid var(--table-border);
        }

        th {
            background-color: var(--table-header);
            font-weight: 600;
            color: var(--primary-blue);
            white-space: nowrap;
            letter-spacing: 0.4px;
            font-size: 13px;
            text-transform: uppercase;
        }

        tr:last-child td { border-bottom: none; }

        tbody tr {
            transition: background-color 0.25s ease;
        }
        tbody tr:hover {
            background-color: var(--table-hover);
        }

        .id-col {
            font-family: "Courier New", Courier, monospace;
            font-weight: 600;
            color: var(--text-muted);
        }

        .username-col { font-weight: 500; color: var(--text-main); }

        /* 密码隐藏 */
        .pwd-wrapper { display: flex; align-items: center; gap: 10px; }
        .pwd-text {
            font-family: monospace; font-size: 16px;
            letter-spacing: 2px; color: var(--text-muted); min-width: 80px;
        }
        .pwd-text.revealed { letter-spacing: normal; color: var(--error-text); font-weight: bold; }

        .pwd-toggle-btn {
            background: none; border: none; cursor: pointer;
            color: #bdc3c7; display: flex; align-items: center;
            justify-content: center; padding: 6px; border-radius: 6px;
            transition: all 0.2s ease;
        }
        .pwd-toggle-btn:hover { background-color: rgba(236, 240, 241, 0.5); color: var(--primary-blue); }
        .pwd-toggle-btn svg { width: 18px; height: 18px; }

        /* 底部操作栏 */
        .footer-action {
            margin-top: 30px;
            display: flex;
            justify-content: center;
            gap: 16px;
            flex-wrap: wrap;
        }

        .btn-back {
            display: inline-block;
            padding: 11px 26px;
            background: rgba(255, 255, 255, 0.55);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            color: var(--primary-blue);
            text-decoration: none;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.35s cubic-bezier(0.4, 0, 0.2, 1);
            letter-spacing: 0.4px;
            border: 1px solid rgba(66, 165, 245, 0.15);
        }
        .btn-back:hover {
            background: var(--primary-blue);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px var(--primary-glow);
        }

        .btn-delete {
            background: #fff;
            color: var(--error-text);
            border: 1px solid rgba(231, 76, 60, 0.3);
            padding: 6px 14px;
            border-radius: 8px;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.3s;
            white-space: nowrap;
            font-weight: 500;
        }
        .btn-delete:hover {
            background: rgba(231, 76, 60, 0.08);
            border-color: var(--error-text);
        }

        .btn-edit {
            background: #fff;
            color: var(--primary-blue);
            border: 1px solid rgba(66, 165, 245, 0.3);
            padding: 6px 14px;
            border-radius: 8px;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.3s;
            white-space: nowrap;
            margin-left: 8px;
            font-weight: 500;
        }
        .btn-edit:hover {
            background: rgba(66, 165, 245, 0.08);
            border-color: var(--primary-blue);
        }
    </style>
</head>
<body>

<!-- 装饰悬浮光斑 -->
<div class="bg-orb bg-orb-1"></div>
<div class="bg-orb bg-orb-2"></div>

<div class="data-card">
    <div class="card-header">
        <h2>用户信息列表</h2>
        <p>系统内所有已注册用户的账户及安全凭证概览</p>
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>用户ID</th>
                <th>用户名</th>
                <th>登录密码</th>
                <th>余额</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <!-- 保留原本的JSTL循环逻辑无缝对接 -->
            <c:forEach items="${userList}" var="user">
                <tr>
                    <td class="id-col"># ${user.id}</td>
                    <td class="username-col">${user.username}</td>

                    <!-- 密码隐私保护模块 -->
                    <td>
                        <div class="pwd-wrapper">
                            <span class="pwd-text" data-real-pwd="${user.password}">••••••••</span>
                            <button class="pwd-toggle-btn" onclick="togglePassword(this)" title="显示/隐藏密码">
                                <svg class="icon-eye-off" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"></path>
                                    <line x1="1" y1="1" x2="23" y2="23"></line>
                                </svg>
                            </button>
                        </div>
                    </td>
                    
                    <td>${user.account.balance}</td>

                    <td>
                        <button
                                type="button"
                                class="btn-delete"
                                onclick="
                                        if (confirm('确认删除用户【${user.username}】吗？')) {
                                        window.location.href = 'delete?id=${user.id}';
                                        }
                                        ">
                            删除
                        </button>
                        <!-- 新增：编辑按钮 -->
                        <button
                                type="button"
                                class="btn-edit"
                                onclick="window.location.href = 'toEditUser?id=${user.id}'">
                            编辑
                        </button>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- 底部的返回操作，体验闭环 -->
    <div class="footer-action">
        <c:choose>
            <c:when test="${userLogin.username == 'admin'}">
                <a href="${pageContext.request.contextPath}/index.jsp" class="btn-back">返回控制中心</a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/index_User.jsp" class="btn-back">返回控制中心</a>
            </c:otherwise>
        </c:choose>
        <a href="${pageContext.request.contextPath}/exportUser" class="btn-back">导出为Excel</a>
        <a href="${pageContext.request.contextPath}/addUser" class="btn-back">添加用户</a>
    </div>
</div>

<!-- 同样配置了无依赖的轻量级隐/显交互引擎 -->
<script>
    function togglePassword(btn) {
        const wrapper = btn.closest('.pwd-wrapper');
        const textSpan = wrapper.querySelector('.pwd-text');
        const realPwd = textSpan.getAttribute('data-real-pwd');

        const eyeOffIcon = `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"></path><line x1="1" y1="1" x2="23" y2="23"></line></svg>`;
        const eyeIcon = `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>`;

        if (textSpan.textContent === '••••••••') {
            textSpan.textContent = realPwd;
            textSpan.classList.add('revealed');
            btn.innerHTML = eyeIcon;
        } else {
            textSpan.textContent = '••••••••';
            textSpan.classList.remove('revealed');
            btn.innerHTML = eyeOffIcon;
        }
    }
</script>
</body>
</html>