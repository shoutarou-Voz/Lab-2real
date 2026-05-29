<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<style>
    table { border-collapse: collapse; width: 100%; max-width: 500px; }
    th, td { border: 1px solid #ccc; padding: 6px 10px; font-size: 14px; }
    th { background: #f0f0f0; font-weight: bold; }
</style>

<h3>User List</h3>
<table border="1" style="width:100%;">
    <thead>
        <tr>
            <th>Username</th>
            <th>Password</th>
            <th>Remember?</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="u" items="${items}">
            <tr>
                <td>${u.username}</td>
                <td>${u.password}</td>
                <td><c:choose><c:when test="${u.remember}">Yes</c:when><c:otherwise>No</c:otherwise></c:choose></td>
            </tr>
        </c:forEach>
    </tbody>
</table>
