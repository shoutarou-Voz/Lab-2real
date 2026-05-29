<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<style>
    .item-card {
        border: 1px solid #ccc;
        padding: 8px;
        text-align: center;
    }
    .item-card .item-img {
        width: 100%;
        height: 80px;
        border: 1px solid #ddd;
        display: flex;
        align-items: center;
        justify-content: center;
        background: #f9f9f9;
        margin-bottom: 5px;
        overflow: hidden;
    }
    .item-card .item-img img {
        max-width: 100%;
        max-height: 100%;
    }
    .item-name {
        background-color: #6a0dad;
        color: white;
        padding: 4px;
        font-size: 13px;
    }
</style>
<div class="item-card">
    <div class="item-img">
        <img src="images/${param.hinh}" alt="${param.name}"
             onerror="this.style.display='none'; this.parentNode.innerHTML='${param.name}'"/>
    </div>
    <div class="item-name">${param.name}</div>
</div>
