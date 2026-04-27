<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Online Voting System</title>
    <link rel="stylesheet" href="/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
</head>
<body>
    <div class="container" style="max-width: 450px; margin-top: 10vh;">
        <div class="glass-card">
            <h1>Register</h1>
            <p style="margin-bottom: 2rem;">Join us and make your vote count.</p>
            
            <form:form action="/register" method="post" modelAttribute="user">
                <div class="form-group">
                    <label for="username">Username</label>
                    <form:input path="username" id="username" required="true" />
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <form:password path="password" id="password" required="true" />
                </div>
                <div class="form-group">
                    <label for="role">Account Type</label>
                    <form:select path="role">
                        <form:option value="VOTER">Voter</form:option>
                        <form:option value="ADMIN">Admin</form:option>
                    </form:select>
                </div>
                <button type="submit" class="btn btn-primary" style="width: 100%;">Create Account</button>
            </form:form>
            
            <div style="margin-top: 1.5rem; text-align: center;">
                <p>Already have an account? <a href="/login" style="color: var(--primary); text-decoration: none;">Login here</a></p>
            </div>
        </div>
    </div>
</body>
</html>
