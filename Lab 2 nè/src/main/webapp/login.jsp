<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<style>
    .login-box {
        border: 1px solid #ccc;
        padding: 10px;
        font-size: 13px;
    }
    .login-box input[type="text"],
    .login-box input[type="password"] {
        width: 100%;
        padding: 4px;
        margin-bottom: 5px;
        border: 1px solid #ccc;
        color: #999;
    }
    .login-box .login-btn {
        display: flex;
        align-items: center;
        justify-content: space-between;
        margin-top: 4px;
    }
    .login-box button {
        padding: 3px 10px;
        background: #f0f0f0;
        border: 1px solid #ccc;
        cursor: pointer;
    }
</style>
<div class="login-box">
    <input type="text" placeholder="Username?"/>
    <input type="password" placeholder="Password?"/>
    <div class="login-btn">
        <label><input type="checkbox"/> Remember me?</label>
        <button>Login</button>
    </div>
</div>
