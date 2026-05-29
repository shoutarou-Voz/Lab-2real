<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi tiết sản phẩm</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; background: #fafafa; }
        .product-card {
            border: 2px solid #28a745;
            display: inline-block;
            min-width: 240px;
            border-radius: 4px;
            overflow: hidden;
            background: #fff;
        }
        .product-name {
            background: #28a745;
            color: white;
            text-align: center;
            padding: 8px;
            font-weight: bold;
        }
        .product-img {
            border: 2px solid #ff8c00;
            margin: 10px;
            height: 140px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #fff8f0;
        }
        .product-img img { max-width: 100%; max-height: 100%; }
        .product-info {
            background: #fff0f0;
            border-top: 2px solid #ff8c00;
            padding: 8px 12px;
            font-size: 14px;
        }
        .product-info ul { list-style: disc; padding-left: 20px; }
        .product-info li { margin-bottom: 4px; }
        .old-price { text-decoration: line-through; }
        .product-date {
            background: #e8f0fe;
            text-align: center;
            padding: 6px;
            font-size: 13px;
        }
        .back-link {
            display: inline-block;
            margin-top: 12px;
        }
    </style>
</head>
<body>

<div class="product-card">
    <div class="product-name">${item.name}</div>

    <div class="product-img">
        <img src="${pageContext.request.contextPath}/images/${item.image}" alt="${item.name}"
             onerror="this.outerHTML='Hình sản phẩm'"/>
    </div>

    <div class="product-info">
        <ul>
            <li>Giá gốc: <span class="old-price"><fmt:formatNumber value="${item.price}" type="number" maxFractionDigits="0"/>$</span></li>
            <li>Giảm giá: <fmt:formatNumber value="${item.discount * 100}" type="number" maxFractionDigits="0"/>%</li>
            <li>Giá mới: <fmt:formatNumber value="${item.newPrice}" type="number" maxFractionDigits="0"/>$</li>
            <li>Mức giá:
                <c:choose>
                    <c:when test="${item.newPrice < 10}">Giá thấp</c:when>
                    <c:when test="${item.newPrice > 100}">Giá cao</c:when>
                    <c:otherwise>Bình thường</c:otherwise>
                </c:choose>
            </li>
        </ul>
    </div>

    <div class="product-date">
        Ngày: <fmt:formatDate value="${item.date}" pattern="dd-MM-yyyy"/>
    </div>
</div>

<div>
    <a class="back-link" href="${pageContext.request.contextPath}/list">← Quay lại danh sách</a>
</div>

</body>
</html>
