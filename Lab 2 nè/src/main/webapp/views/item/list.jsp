<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách sản phẩm</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; background: #f5f5f5; }
        .product-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
            max-width: 900px;
        }
        .product-card {
            border: 2px solid #28a745;
            border-radius: 4px;
            overflow: hidden;
            background: white;
        }
        .product-name {
            background: #6a0dad;
            color: white;
            text-align: center;
            padding: 8px;
            font-size: 14px;
            font-weight: bold;
        }
        .product-img-box {
            border: 2px solid #ff8c00;
            margin: 10px;
            height: 120px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #fff8f0;
            cursor: pointer;
        }
        .product-img-box img { max-width: 100%; max-height: 100%; }
        .product-img-box:hover { opacity: 0.85; }
        .product-price {
            padding: 5px 10px 10px 10px;
            font-size: 14px;
        }
        .old-price {
            text-decoration: line-through;
            color: #999;
            margin-right: 5px;
        }
        .new-price { color: #c00; font-weight: bold; }
    </style>
</head>
<body>

<div class="product-grid">
    <c:forEach var="item" items="${items}">
        <fmt:formatDate value="${item.date}" pattern="yyyy-MM-dd" var="dateParam" />
        <div class="product-card">
            <div class="product-name">${item.name}</div>

            <c:url var="detailUrl" value="/detail">
                <c:param name="name" value="${item.name}" />
                <c:param name="image" value="${item.image}" />
                <c:param name="price" value="${item.price}" />
                <c:param name="discount" value="${item.discount}" />
                <c:param name="date" value="${dateParam}" />
            </c:url>

            <a href="${detailUrl}">
                <div class="product-img-box">
                    <img src="${pageContext.request.contextPath}/images/${item.image}" alt="${item.name}"
                         onerror="this.outerHTML='${item.name}'"/>
                </div>
            </a>

            <div class="product-price">
                <span class="old-price">$<fmt:formatNumber value="${item.price}" type="number" maxFractionDigits="0"/></span>
                <span class="new-price">$<fmt:formatNumber value="${item.newPrice}" type="number" maxFractionDigits="0"/></span>
            </div>
        </div>
    </c:forEach>
</div>

</body>
</html>
