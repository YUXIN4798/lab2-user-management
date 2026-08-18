<%--
  Created by IntelliJ IDEA.
  User: YUXIN
  Date: 2026/6/15
  Time: 12:19
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>修改用户信息 - 用户管理系统</title>
    <style>
        /* 全局统一色彩变量（与登录/注册页严丝合缝对齐） */
        :root {
            --bg-gradient: linear-gradient(135deg, #e3f2fd 0%, #bbdefb 100%);
            --primary-blue: #42a5f5;
            --primary-hover: #1e88e5;
            --secondary-bg: #f5f7fa;
            --text-main: #2c3e50;
            --text-muted: #7f8c8d;
            --input-border: #dcdfe6;
            --error-text: #e74c3c;
            --error-bg: #fdf2f0;
            --error-border: #f5c6cb;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            background: var(--bg-gradient);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "Microsoft YaHei", sans-serif;
            color: var(--text-main);
        }

        /* 编辑卡片样式（与登录/注册卡片保持一致） */
        .edit-card {
            background: rgba(255, 255, 255, 0.95);
            width: 100%;
            max-width: 400px;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(25, 118, 210, 0.08);
            animation: slideUpFade 0.6s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .card-header {
            text-align: center;
            margin-bottom: 25px;
        }

        .card-header h3 {
            font-size: 24px;
            font-weight: 600;
            color: var(--text-main);
            margin-bottom: 6px;
        }

        .card-header p {
            font-size: 14px;
            color: var(--text-muted);
        }

        /* 表单项布局 */
        .form-item {
            margin-bottom: 20px;
            display: flex;
            flex-direction: column;
        }

        label {
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 8px;
            color: var(--text-main);
        }

        /* 统一输入框修饰 */
        input {
            width: 100%;
            padding: 14px 16px;
            font-size: 15px;
            border: 1px solid var(--input-border);
            border-radius: 12px;
            background-color: #fafbfc;
            transition: all 0.3s ease;
            color: var(--text-main);
        }

        input:focus {
            outline: none;
            border-color: var(--primary-blue);
            background-color: #fff;
            box-shadow: 0 0 0 4px rgba(66, 165, 245, 0.15);
        }

        /* 密码框 + 眼睛按钮容器 */
        .pwd-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .pwd-wrapper input {
            padding-right: 48px;
        }

        .pwd-toggle-btn {
            position: absolute;
            right: 8px;
            background: none;
            border: none;
            cursor: pointer;
            color: #bdc3c7;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 6px;
            border-radius: 6px;
            transition: all 0.2s ease;
        }

        .pwd-toggle-btn:hover {
            background-color: #ecf0f1;
            color: var(--primary-blue);
        }

        .pwd-toggle-btn svg {
            width: 20px;
            height: 20px;
        }

        /* 按钮容器 */
        .button-group {
            margin-top: 30px;
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .btn {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
            transition: all 0.3s ease;
            letter-spacing: 0.5px;
        }

        /* 主按钮：提交修改 */
        .btn-primary {
            background-color: var(--primary-blue);
            color: white;
            box-shadow: 0 4px 15px rgba(66, 165, 245, 0.3);
        }

        .btn-primary:hover {
            background-color: var(--primary-hover);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(30, 136, 229, 0.4);
        }

        /* 次按钮：返回列表 */
        .btn-secondary {
            background-color: var(--secondary-bg);
            color: var(--text-main);
            border: 1px solid #e1e4e8;
        }

        .btn-secondary:hover {
            background-color: #e2e6eb;
        }

        @keyframes slideUpFade {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="edit-card">
    <div class="card-header">
        <h3>修改用户信息</h3>
        <p>编辑用户 ${user.username} 的账户资料</p>
    </div>

    <form action="${pageContext.request.contextPath}/updateUser" method="post">
        <input type="hidden" name="id" value="${user.id}">

        <div class="form-item">
            <label for="username">用户名</label>
            <input type="text" id="username" name="username" value="${user.username}" required>
        </div>

        <div class="form-item">
            <label for="password">密  码</label>
            <div class="pwd-wrapper">
                <input type="password" id="password" name="password" value="${user.password}" required>
                <button type="button" class="pwd-toggle-btn" onclick="togglePwd(this)" title="显示/隐藏密码">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"></path>
                        <line x1="1" y1="1" x2="23" y2="23"></line>
                    </svg>
                </button>
            </div>
        </div>

        <div class="form-item">
            <label for="balance">余  额</label>
            <input type="number" step="0.01" id="balance" name="balance" value="${user.account.balance}" required>
        </div>

        <div class="button-group">
            <button type="submit" class="btn btn-primary">提交修改</button>
            <a href="${pageContext.request.contextPath}/showUsers" class="btn btn-secondary">返回列表</a>
        </div>
    </form>
</div>

<script>
    function togglePwd(btn) {
        const wrapper = btn.closest('.pwd-wrapper');
        const input = wrapper.querySelector('input');

        const eyeOffIcon = `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"></path><line x1="1" y1="1" x2="23" y2="23"></line></svg>`;
        const eyeIcon = `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>`;

        if (input.type === 'password') {
            input.type = 'text';
            btn.innerHTML = eyeIcon;
        } else {
            input.type = 'password';
            btn.innerHTML = eyeOffIcon;
        }
    }
</script>
</body>
</html>
