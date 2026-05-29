<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<style>
    .nav { background-color: #6a0dad; padding: 8px 20px; }
    .nav a { color: white; text-decoration: underline; margin-right: 15px; font-size: 13px; }
</style>
<div class="nav">
    <a href="${pageContext.request.contextPath}/layout.jsp">Home</a>
    <a href="${pageContext.request.contextPath}/list">Products</a>
    <a href="${pageContext.request.contextPath}/user">Users</a>
    <a href="${pageContext.request.contextPath}/detail">Detail</a>
    <a href="#">Contact Us</a>
</div>
