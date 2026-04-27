<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Online Voting System</title>
    <link rel="stylesheet" href="/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
</head>
<body>
    <nav>
        <div class="nav-logo">VOTEX ADMIN</div>
        <div class="nav-links">
            <a href="/dashboard">Voter View</a>
            <a href="/admin/results">Results</a>
            <a href="/logout" style="color: #ef4444;">Logout</a>
        </div>
    </nav>

    <div class="container">
        <h1>Candidate Management</h1>
        
        <div class="glass-card" style="margin-bottom: 3rem;">
            <h2>Add New Candidate</h2>
            <form:form action="/admin/addCandidate" method="post" modelAttribute="newCandidate">
                <div class="form-group">
                    <label for="name">Candidate Name</label>
                    <form:input path="name" id="name" required="true" placeholder="Enter candidate name" />
                </div>
                <div class="form-group">
                    <label for="description">Description</label>
                    <form:textarea path="description" id="description" rows="3" placeholder="Enter candidate platform/bio" />
                </div>
                <button type="submit" class="btn btn-primary">Add Candidate</button>
            </form:form>
        </div>

        <h2>Existing Candidates</h2>
        <div class="candidate-grid">
            <c:forEach items="${candidates}" var="candidate">
                <div class="glass-card candidate-card">
                    <div>
                        <div style="display: flex; justify-content: space-between; align-items: start;">
                            <h2>${candidate.name}</h2>
                            <span class="vote-badge">${candidate.voteCount} Votes</span>
                        </div>
                        <p>${candidate.description}</p>
                    </div>
                    <div style="margin-top: 1.5rem;">
                        <a href="/admin/deleteCandidate/${candidate.id}" class="btn btn-danger" style="width: 100%;">Remove Candidate</a>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>
