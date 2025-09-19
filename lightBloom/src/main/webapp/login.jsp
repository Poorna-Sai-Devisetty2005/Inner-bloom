<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Inner Bloom</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        :root { --primary-color: #047857; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(to top right, #5399a0, #3c7267); }
        .profile-container {
            max-width: 500px;
            margin: 80px auto;
            padding: 2rem;
            background-color: #ffffff;
            border-radius: 1rem;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }
        .auth-form { display: flex; flex-direction: column; gap: 1rem; }
        .auth-form input { padding: 0.75rem; border-radius: 0.5rem; border: 1px solid #b7bfc9; }
        .auth-form input:focus { outline: none; border-color: var(--primary-color); }
        .btn { background-color: var(--primary-color); color: white; padding: 0.75rem 1.5rem; border-radius: 9999px; font-weight: 600; text-align: center; transition: background-color 0.3s; }
        .btn:hover { background-color: #065f46; }
    </style>
</head>
<body class="text-gray-800">
    <div class="profile-container">
        <h1 class="text-3xl md:text-4xl font-bold text-gray-800 mb-6 text-center">Login to Inner Bloom</h1>
        
        <form id="login-form" class="auth-form" action="LoginServlet" method="post">
            <label>Email</label>
            <input type="email" name="email" required>
            <label>Password</label>
            <input type="password" name="password" required>
            <button type="submit" class="btn">Login</button>
        </form>

        <p class="text-center text-gray-600 mt-4">
            Don't have an account? 
            <a href="<%= request.getContextPath() %>/register.jsp" class="text-teal-600 font-semibold hover:underline">Sign Up</a>
        </p>
    </div>
</body>
</html>