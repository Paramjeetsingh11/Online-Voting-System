<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Online Voting System</title>
    <link rel="stylesheet" href="/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
</head>
<body>
    <div class="container" style="max-width: 450px; margin-top: 10vh;">
        <div class="glass-card">
            <h1>Login</h1>
            <p style="margin-bottom: 2rem;">Welcome back! Please login to your account.</p>
            
            <form action="/login" method="post">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" required>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required>
                </div>
                <button type="submit" class="btn btn-primary" style="width: 100%;">Login</button>
            </form>
            
            <div style="margin-top: 1.5rem; text-align: center;">
                <p>Don't have an account? <a href="/register" style="color: var(--primary); text-decoration: none;">Register here</a></p>
            </div>
        </div>
    </div>
</body>
</html>
