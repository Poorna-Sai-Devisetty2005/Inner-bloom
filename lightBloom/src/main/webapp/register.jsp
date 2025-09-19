<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up - Inner Bloom</title>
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
        .auth-form input, .auth-form select { padding: 0.75rem; border-radius: 0.5rem; border: 1px solid #b7bfc9; }
        .auth-form input:focus { outline: none; border-color: var(--primary-color); }
        .btn { background-color: var(--primary-color); color: white; padding: 0.75rem 1.5rem; border-radius: 9999px; font-weight: 600; text-align: center; transition: background-color 0.3s; }
        .btn:hover { background-color: #065f46; }
        .status-message {
            margin-bottom: 1.5rem;
            padding: 1rem;
            border-radius: 0.5rem;
            text-align: center;
        }
        .status-message.success {
            background-color: #d1fae5;
            color: #065f46;
        }
        .status-message.error {
            background-color: #fee2e2;
            color: #991b1b;
        }
    </style>
</head>
<body class="text-gray-800">
    <div class="profile-container">
        <h1 class="text-3xl md:text-4xl font-bold text-gray-800 mb-6 text-center">Create Your Account</h1>
        
        <%-- Display the status message from the servlet --%>
        <% String status = (String) request.getAttribute("status"); %>
        <% if (status != null) { %>
            <div class="status-message <%= status.contains("Successfully") ? "success" : "error" %>">
                <%= status %>
            </div>
        <% } %>

        <form id="signup-form" class="auth-form" action="RegisterServlet" method="get">
            <label>Email</label>
            <input type="email" name="email" required>
            <label>Username</label>
            <input type="text" name="username" required>
            <label>Password</label>
            <input type="password" name="password" required>
            <label>Gender</label>
            <select name="gender">
                <option>Male</option>
                <option>Female</option>
                <option>Other</option>
            </select>
            <label>Mobile Number</label>
            <input type="tel" name="mobile" pattern="[0-9]{10}" title="Ten digits number" required>
            <label>Age</label>
            <input type="number" name="age" min="10">
            <label>Weight (kg)</label>
            <input type="number" name="weight" min="20">
            <label>Height (cm)</label>
            <input type="number" name="height" min="50">
            <button type="submit" class="btn">Sign Up</button>
        </form>

        <p class="text-center text-gray-600 mt-4">
            Already have an account? 
            <a href="<%= request.getContextPath() %>/login.jsp" class="text-teal-600 font-semibold hover:underline">Login</a>
        </p>
    </div>
</body>
</html>