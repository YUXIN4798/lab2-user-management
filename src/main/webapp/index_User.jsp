<%--
  Created by IntelliJ IDEA.
  User: YUXIN
  Date: 2026/6/18
  Time: 9:08
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>登录成功 - 用户管理系统</title>
    <style>
        :root {
            --primary-blue: #42a5f5;
            --primary-hover: #1e88e5;
            --primary-glow: rgba(66, 165, 245, 0.35);
            --secondary-bg: rgba(255, 255, 255, 0.45);
            --text-main: #1a2332;
            --text-muted: #6b7d95;
            --danger-text: #e74c3c;
            --danger-bg: rgba(253, 242, 240, 0.85);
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
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "Microsoft YaHei", Roboto, sans-serif;
            color: var(--text-main);
            background:
                radial-gradient(ellipse at 20% 20%, rgba(66, 165, 245, 0.12) 0%, transparent 60%),
                radial-gradient(ellipse at 80% 70%, rgba(100, 143, 255, 0.10) 0%, transparent 55%),
                radial-gradient(ellipse at 50% 50%, rgba(187, 222, 251, 0.25) 0%, transparent 70%),
                linear-gradient(160deg, #e8f0fe 0%, #d2e3fc 40%, #f0f4f8 100%);
            overflow: hidden;
        }

        .bg-orb {
            position: fixed; border-radius: 50%; filter: blur(80px);
            pointer-events: none; z-index: 0;
        }
        .bg-orb-1 {
            width: 420px; height: 420px; background: rgba(66, 165, 245, 0.13);
            top: -120px; right: -100px; animation: floatOrb1 14s ease-in-out infinite;
        }
        .bg-orb-2 {
            width: 300px; height: 300px; background: rgba(129, 180, 250, 0.11);
            bottom: -80px; left: -60px; animation: floatOrb2 18s ease-in-out infinite;
        }
        .bg-orb-3 {
            width: 200px; height: 200px; background: rgba(100, 143, 255, 0.08);
            top: 50%; left: 50%; transform: translate(-50%, -50%);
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

        .glass-card {
            position: relative; z-index: 1;
            background: var(--glass-bg);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid var(--glass-border);
            padding: 45px 40px;
            border-radius: 24px;
            box-shadow: var(--glass-shadow);
            width: 100%;
            max-width: 400px;
            text-align: center;
            animation: cardSlideUp 0.7s cubic-bezier(0.16, 1, 0.3, 1);
            transition: box-shadow 0.4s ease, transform 0.4s ease;
        }
        .glass-card:hover {
            box-shadow: var(--glass-shadow-hover);
            transform: translateY(-2px);
        }

        @keyframes cardSlideUp {
            from { opacity: 0; transform: translateY(36px) scale(0.97); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }

        .success-icon {
            width: 72px; height: 72px;
            background: rgba(66, 165, 245, 0.10);
            border: 1px solid rgba(66, 165, 245, 0.18);
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0 auto 24px;
            color: var(--primary-blue);
            animation: iconPulse 2.5s ease-in-out infinite;
        }

        @keyframes iconPulse {
            0%, 100% { box-shadow: 0 0 0 0 rgba(66, 165, 245, 0.25); }
            50% { box-shadow: 0 0 0 16px rgba(66, 165, 245, 0); }
        }

        .success-icon svg { width: 34px; height: 34px; }

        h1 {
            font-size: 26px; font-weight: 700;
            letter-spacing: 1px; margin-bottom: 8px;
        }

        .subtitle {
            font-size: 14px; color: var(--text-muted);
            margin-bottom: 36px; letter-spacing: 0.3px;
        }

        .action-group {
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        .btn {
            display: block;
            padding: 15px 20px;
            border-radius: 14px;
            font-size: 15px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.35s cubic-bezier(0.4, 0, 0.2, 1);
            letter-spacing: 0.6px;
            position: relative; overflow: hidden;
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

        .btn-danger {
            background: transparent;
            color: var(--text-muted);
            margin-top: 10px;
        }
        .btn-danger:hover {
            background: var(--danger-bg);
            backdrop-filter: blur(6px);
            -webkit-backdrop-filter: blur(6px);
            color: var(--danger-text);
        }
    </style>
</head>
<body>

<!-- 装饰悬浮光斑 -->
<div class="bg-orb bg-orb-1"></div>
<div class="bg-orb bg-orb-2"></div>
<div class="bg-orb bg-orb-3"></div>

<div class="glass-card">
    <div class="success-icon">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
            <polyline points="20 6 9 17 4 12"></polyline>
        </svg>
    </div>

    <h1>登录成功</h1>
    <p class="subtitle">欢迎回来，${userLogin.username},请选择接下来的操作</p>

    <div class="action-group">
        <a href="http://localhost:8080/Lab2/showAccount" class="btn btn-secondary">查询当前账户</a>
        <a href="http://localhost:8080/Lab2/logout" class="btn btn-danger">退出当前账号</a>
    </div>
</div>

</body>
</html>

