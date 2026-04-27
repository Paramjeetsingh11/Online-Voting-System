<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Voter Dashboard - Online Voting System</title>
    <link rel="stylesheet" href="/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
</head>
<body>
    <nav>
        <div class="nav-logo">VOTEX</div>
        <div class="nav-links">
            <span style="color: var(--text-muted);">Hello, ${user.username}</span>
            <c:if test="${user.role == 'ADMIN'}">
                <a href="/admin/dashboard">Admin Panel</a>
            </c:if>
            <a href="/logout" style="color: #ef4444;">Logout</a>
        </div>
    </nav>

    <div class="container">
        <header style="margin-bottom: 3rem;">
            <h1>Voter Dashboard</h1>
            <p>Welcome to the 2026 General Election. Please cast your vote for one of the candidates below.</p>
        </header>

        <c:if test="${param.success != null}">
            <div class="alert alert-success">
                Your vote has been cast successfully! Thank you for participating.
            </div>
        </c:if>

        <c:choose>
            <c:when test="${user.hasVoted}">
                <div class="glass-card" style="text-align: center; border-color: var(--primary);">
                    <h2 style="color: var(--primary);">You Have Already Voted</h2>
                    <p>Thank you for your participation in this election. You can view the current results below.</p>
                    <a href="/admin/results" class="btn btn-primary" style="margin-top: 1.5rem;">View Live Results</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="candidate-grid">
                    <c:forEach items="${candidates}" var="candidate">
                        <div class="glass-card candidate-card">
                            <div>
                                <h2>${candidate.name}</h2>
                                <p>${candidate.description}</p>
                            </div>
                            <form action="/vote" method="post" style="margin-top: 1.5rem;">
                                <input type="hidden" name="candidateId" value="${candidate.id}">
                                <button type="submit" class="btn btn-primary" style="width: 100%;">Vote for ${candidate.name}</button>
                            </form>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
