<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Online Shopping Mall</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: Arial, sans-serif; background: #fff; }
        .header { display: flex; justify-content: space-between; align-items: center; padding: 10px 20px; }
        .header h1 { color: #6a0dad; font-size: 28px; }
        .logo-box { border: 1px solid #ccc; padding: 10px 20px; }
        .main { display: flex; padding: 10px; }
        .products { flex: 3; display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px; padding: 10px; }
        .sidebar { flex: 1; padding: 10px; display: flex; flex-direction: column; gap: 10px; }
        .footer { text-align: center; padding: 10px; background: #f0f0f0; border-top: 1px solid #ccc; font-size: 13px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>Online Shopping Mall</h1>
        <div class="logo-box">Logo</div>
    </div>

    <%@include file="menu.jsp"%>

    <div class="main">
        <div class="products">
            <jsp:include page="item.jsp">
                <jsp:param name="name" value="San pham 1"/>
                <jsp:param name="hinh" value="sp1.jpg"/>
            </jsp:include>
            <jsp:include page="item.jsp">
                <jsp:param name="name" value="San pham 2"/>
                <jsp:param name="hinh" value="sp2.jpg"/>
            </jsp:include>
            <jsp:include page="item.jsp">
                <jsp:param name="name" value="San pham 3"/>
                <jsp:param name="hinh" value="sp3.jpg"/>
            </jsp:include>
            <jsp:include page="item.jsp">
                <jsp:param name="name" value="San pham 4"/>
                <jsp:param name="hinh" value="sp4.jpg"/>
            </jsp:include>
            <jsp:include page="item.jsp">
                <jsp:param name="name" value="San pham 5"/>
                <jsp:param name="hinh" value="sp5.jpg"/>
            </jsp:include>
            <jsp:include page="item.jsp">
                <jsp:param name="name" value="San pham 6"/>
                <jsp:param name="hinh" value="sp6.jpg"/>
            </jsp:include>
        </div>
        <div class="sidebar">
            <%@include file="login.jsp"%>
            <%@include file="category.jsp"%>
        </div>
    </div>

    <div class="footer">FPT Polytechnic @2020. All rights reserved.</div>
</body>
</html>
