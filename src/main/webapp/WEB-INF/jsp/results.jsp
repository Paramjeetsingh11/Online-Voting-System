<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Election Results - Online Voting System</title>
    <link rel="stylesheet" href="/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
</head>
<body>
    <nav>
        <div class="nav-logo">VOTEX</div>
        <div class="nav-links">
            <a href="/dashboard">Back to Dashboard</a>
            <a href="/logout" style="color: #ef4444;">Logout</a>
        </div>
    </nav>

    <div class="container">
        <header style="margin-bottom: 3rem; text-align: center;">
            <h1>Live Election Results</h1>
            <p>Real-time vote tallies for all candidates.</p>
        </header>

        <%-- Calculate total votes once --%>
        <c:set var="totalVotes" value="0" />
        <c:forEach items="${candidates}" var="c">
            <c:set var="totalVotes" value="${totalVotes + c.voteCount}" />
        </c:forEach>

        <div class="glass-card">
            <div style="margin-top: 2rem;">
                <c:forEach items="${candidates}" var="candidate">
                    <div style="margin-bottom: 2rem;">
                        <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                            <span style="font-weight: 600;">${candidate.name}</span>
                            <span style="color: var(--primary); font-weight: 800;">${candidate.voteCount} Votes</span>
                        </div>
                        <div style="width: 100%; height: 12px; background: rgba(255,255,255,0.05); border-radius: 6px; overflow: hidden;">
                            <c:choose>
                                <c:when test="${totalVotes > 0}">
                                    <c:set var="percent" value="${(candidate.voteCount * 100.0) / totalVotes}" />

                                    <c:set var="widthStyle" value="width: ${percent}%;" />
                                    <div style="${widthStyle} height: 100%; background: var(--primary); transition: width 1s ease;"></div>
                                </c:when>

                                <c:otherwise>
                                    <div style="width: 0%; height: 100%; background: var(--primary);"></div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </c:forEach>

            </div>
            
            <c:if test="${empty candidates}">
                <p style="text-align: center;">No candidates have been registered yet.</p>
            </c:if>
        </div>
    </div>
</body>
</html>
