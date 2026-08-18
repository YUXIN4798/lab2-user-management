<%--
  Created by IntelliJ IDEA.
  User: YUXIN
  Date: 2026/5/14
  Time: 9:15
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户注册 - 用户管理系统</title>
    <style>
        :root {
            --primary-blue: #42a5f5;
            --primary-hover: #1e88e5;
            --primary-glow: rgba(66, 165, 245, 0.35);
            --secondary-bg: rgba(255, 255, 255, 0.45);
            --text-main: #1a2332;
            --text-muted: #6b7d95;
            --input-border: rgba(220, 223, 230, 0.6);
            --error-text: #e74c3c;
            --error-bg: rgba(253, 242, 240, 0.85);
            --error-border: rgba(245, 198, 203, 0.8);
            --glass-bg: rgba(255, 255, 255, 0.72);
            --glass-border: rgba(255, 255, 255, 0.55);
            --glass-shadow: 0 8px 32px rgba(25, 118, 210, 0.12), 0 2px 8px rgba(0, 0, 0, 0.04);
            --glass-shadow-hover: 0 12px 40px rgba(25, 118, 210, 0.18), 0 4px 12px rgba(0, 0, 0, 0.06);
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "Microsoft YaHei", sans-serif;
            color: var(--text-main);
            background:
                radial-gradient(ellipse at 20% 20%, rgba(66, 165, 245, 0.12) 0%, transparent 60%),
                radial-gradient(ellipse at 80% 70%, rgba(100, 143, 255, 0.10) 0%, transparent 55%),
                radial-gradient(ellipse at 50% 50%, rgba(187, 222, 251, 0.25) 0%, transparent 70%),
                linear-gradient(160deg, #e8f0fe 0%, #d2e3fc 40%, #f0f4f8 100%);
            overflow: hidden;
        }

        /* ======== 装饰悬浮光斑 ======== */
        .bg-orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            pointer-events: none;
            z-index: 0;
        }
        .bg-orb-1 {
            width: 420px; height: 420px;
            background: rgba(66, 165, 245, 0.13);
            top: -120px; right: -100px;
            animation: floatOrb1 14s ease-in-out infinite;
        }
        .bg-orb-2 {
            width: 300px; height: 300px;
            background: rgba(129, 180, 250, 0.11);
            bottom: -80px; left: -60px;
            animation: floatOrb2 18s ease-in-out infinite;
        }
        .bg-orb-3 {
            width: 200px; height: 200px;
            background: rgba(100, 143, 255, 0.08);
            top: 50%; left: 50%;
            transform: translate(-50%, -50%);
            animation: floatOrb3 12s ease-in-out infinite;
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
        @keyframes floatOrb3 {
            0%, 100% { transform: translate(-50%, -50%) scale(1); }
            50% { transform: translate(-50%, -50%) scale(1.25); opacity: 0.6; }
        }

        /* ======== 毛玻璃卡片 ======== */
        .register-card {
            position: relative;
            z-index: 1;
            background: var(--glass-bg);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid var(--glass-border);
            width: 100%;
            max-width: 420px;
            padding: 44px 40px;
            border-radius: 24px;
            box-shadow: var(--glass-shadow);
            animation: cardSlideUp 0.7s cubic-bezier(0.16, 1, 0.3, 1);
            transition: box-shadow 0.4s ease, transform 0.4s ease;
        }
        .register-card:hover {
            box-shadow: var(--glass-shadow-hover);
            transform: translateY(-2px);
        }

        @keyframes cardSlideUp {
            from { opacity: 0; transform: translateY(36px) scale(0.97); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }

        .card-header { text-align: center; margin-bottom: 25px; }
        .card-header h3 {
            font-size: 26px; font-weight: 700; color: var(--text-main);
            letter-spacing: 0.8px; margin-bottom: 8px;
        }
        .card-header p { font-size: 14px; color: var(--text-muted); letter-spacing: 0.3px; }

        .form-item { margin-bottom: 20px; display: flex; flex-direction: column; }
        label {
            font-size: 13px; font-weight: 600; margin-bottom: 8px;
            color: var(--text-main); letter-spacing: 0.4px; text-transform: uppercase;
        }

        input {
            width: 100%; padding: 14px 18px; font-size: 15px;
            border: 1px solid var(--input-border);
            border-radius: 14px;
            background: rgba(255, 255, 255, 0.55);
            backdrop-filter: blur(6px);
            -webkit-backdrop-filter: blur(6px);
            transition: all 0.35s cubic-bezier(0.4, 0, 0.2, 1);
            color: var(--text-main);
        }
        input:focus {
            outline: none;
            border-color: var(--primary-blue);
            background: rgba(255, 255, 255, 0.85);
            box-shadow: 0 0 0 4px var(--primary-glow), inset 0 1px 3px rgba(66, 165, 245, 0.06);
            transform: translateY(-1px);
        }
        input::placeholder { color: #a8b5c4; }

        .button-group { margin-top: 32px; display: flex; flex-direction: column; gap: 14px; }

        .btn {
            width: 100%; padding: 15px; border: none; border-radius: 14px; font-size: 16px;
            font-weight: 600; cursor: pointer; text-decoration: none; text-align: center;
            transition: all 0.35s cubic-bezier(0.4, 0, 0.2, 1);
            letter-spacing: 0.6px; position: relative; overflow: hidden;
        }
        .btn::after {
            content: ''; position: absolute; top: 50%; left: 50%;
            width: 0; height: 0; border-radius: 50%;
            background: rgba(255, 255, 255, 0.3);
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }
        .btn:active::after { width: 300px; height: 300px; }

        .btn-primary {
            background: linear-gradient(135deg, #42a5f5 0%, #5c9cf0 50%, #42a5f5 100%);
            background-size: 200% 200%;
            color: white;
            animation: gradientShift 4s ease infinite;
            box-shadow: 0 4px 18px var(--primary-glow);
        }
        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 28px rgba(66, 165, 245, 0.45);
        }
        @keyframes gradientShift {
            0%, 100% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
        }

        .btn-secondary {
            background: rgba(255, 255, 255, 0.50);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            color: var(--text-main);
            border: 1px solid rgba(255, 255, 255, 0.6);
        }
        .btn-secondary:hover {
            background: rgba(66, 165, 245, 0.08);
            border-color: rgba(66, 165, 245, 0.25);
            transform: translateY(-2px);
        }

        .error-msg {
            margin-bottom: 20px; padding: 12px 16px;
            background: var(--error-bg);
            backdrop-filter: blur(6px);
            -webkit-backdrop-filter: blur(6px);
            color: var(--error-text);
            border: 1px solid var(--error-border);
            border-radius: 12px; font-size: 14px; text-align: center;
            animation: errorShake 0.5s ease-in-out;
        }

        @keyframes errorShake {
            0%, 100% { transform: translateX(0); }
            20%, 60% { transform: translateX(-6px); }
            40%, 80% { transform: translateX(6px); }
        }

        /* ======== 验证码弹窗 ======== */
        .modal-overlay {
            position: fixed; top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(0, 0, 0, 0.35);
            backdrop-filter: blur(8px);
            -webkit-backdrop-filter: blur(8px);
            display: none;
            justify-content: center; align-items: center; z-index: 1000;
        }
        .modal-overlay.active { display: flex; }

        .modal-content {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(24px);
            -webkit-backdrop-filter: blur(24px);
            border: 1px solid rgba(255, 255, 255, 0.6);
            width: 90%; max-width: 340px; padding: 36px 28px;
            border-radius: 24px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.18);
            animation: cardSlideUp 0.35s ease-out; text-align: center;
        }
        .modal-content h4 { font-size: 18px; margin-bottom: 22px; color: var(--text-main); font-weight: 700; }

        .captcha-img-box { margin-bottom: 22px; display: flex; justify-content: center; }
        .captcha-img-box img {
            border-radius: 12px; border: 1px solid var(--input-border); cursor: pointer;
            transition: all 0.3s;
        }
        .captcha-img-box img:hover {
            box-shadow: 0 0 18px rgba(66, 165, 245, 0.25);
            transform: scale(1.02);
        }

        .modal-buttons { display: flex; gap: 16px; margin-top: 28px; }
        .modal-buttons .btn { padding: 13px; font-size: 15px; }
    </style>
</head>
<body>

<!-- 装饰悬浮光斑 -->
<div class="bg-orb bg-orb-1"></div>
<div class="bg-orb bg-orb-2"></div>
<div class="bg-orb bg-orb-3"></div>

<div class="register-card">
    <div class="card-header">
        <h3>用户注册</h3>
        <p>欢迎加入，请填写以下信息完成注册</p>
    </div>

    <!-- 提交逻辑与参数依然维持原状，确保后台不断联 -->
    <form id="registForm" action="${pageContext.request.contextPath}/regist" method="post" onsubmit="return handleFormSubmit(event)">

        <!-- === 报错提示已遵循规范上移至表单顶部 === -->
        <c:if test="${not empty msg}">
            <div class="error-msg">⚠ ${msg}</div>
        </c:if>

        <div class="form-item">
            <label for="username">用户名</label>
            <input type="text" id="username" name="username" placeholder="请输入用户名" required>
        </div>

        <div class="form-item">
            <label for="password">密 码</label>
            <input type="password" id="password" name="password" placeholder="请输入密码" required>
        </div>

        <div class="form-item">
            <label for="repassword">确认密码</label>
            <input type="password" id="repassword" name="repassword" placeholder="请再次输入确认密码" required>
        </div>

        <div class="button-group">
            <button type="submit" class="btn btn-primary">立即注册</button>

            <!-- 新增的前往登录按钮。请依据实际项目的路由调整 href 的路径地址 -->
            <!-- 这里假设返回到项目的根路径或者 index.jsp 代表登录页 -->
            <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">已有账号？前往登录</a>
        </div>

        <!-- ================= 验证码弹窗 HTML ================= -->
        <div class="modal-overlay" id="captchaModal">
            <div class="modal-content">
                <h4>请输入安全验证码</h4>

                <div class="captcha-img-box">
                    <img src="${pageContext.request.contextPath}/captcha" onclick="this.src='${pageContext.request.contextPath}/captcha?'+new Date().getTime()" title="点击刷新" id="captchaImage">
                </div>

                <input type="text" id="inputCode" name="inputCode" placeholder="请输入验证码">

                <div class="modal-buttons">
                    <button type="button" class="btn btn-secondary" onclick="closeCaptchaModal()">取消</button>
                    <button type="button" class="btn btn-primary" onclick="submitRealForm()">确认</button>
                </div>
            </div>
        </div>

    </form>
</div>

<script>
    let isCaptchaPassed = false;

    function handleFormSubmit(event) {
        if (!isCaptchaPassed) {
            event.preventDefault();

            document.getElementById('captchaModal').classList.add('active');

            const captchaImg = document.getElementById('captchaImage');
            captchaImg.src = '${pageContext.request.contextPath}/captcha?' + new Date().getTime();

            return false;
        }
        return true;
    }

    function closeCaptchaModal() {
        document.getElementById('captchaModal').classList.remove('active');
        document.getElementById('inputCode').value = '';
    }

    function submitRealForm() {
        const inputCode = document.getElementById('inputCode').value;
        if (inputCode.trim() === '') {
            alert('请先填写验证码！');
            return;
        }

        isCaptchaPassed = true;
        document.getElementById('registForm').submit();
    }
</script>
</body>
</html>
