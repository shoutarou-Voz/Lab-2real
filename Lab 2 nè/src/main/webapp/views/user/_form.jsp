<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<style>
    .form-section { max-width: 400px; }
    .msg-box {
        background-color: yellow;
        padding: 5px 10px;
        margin-bottom: 8px;
        display: inline-block;
        font-weight: bold;
    }
    .form-section label { display: inline-block; width: 80px; }
    .form-section input[type="text"],
    .form-section input[type="password"] {
        width: 220px;
        padding: 3px;
        border: 1px solid #ccc;
        margin-bottom: 5px;
    }
    .form-section button {
        padding: 4px 12px;
        margin-top: 5px;
    }
</style>

<h3>User Edition</h3>
<div class="form-section">
    <div class="msg-box">${message}</div><br>
    <form action="${pageContext.request.contextPath}/user" method="post">
        <label>Username:</label>
        <input type="text" name="username" value="${form.username}"><br>
        <label>Password:</label>
        <input type="password" name="password" value="${form.password}"><br>
        <label></label>
        <input type="checkbox" name="remember" <c:if test="${form.remember}">checked</c:if>>
        Remember me?
        <br>
        <button type="submit">Create</button>
    </form>
</div>
