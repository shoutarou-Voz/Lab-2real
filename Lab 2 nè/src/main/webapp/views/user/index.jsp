<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Management</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        h2 { margin-bottom: 15px; }
        hr { margin: 15px 0; border: 0; border-top: 1px solid #ccc; }
    </style>
</head>
<body>
    <h2>User Management</h2>
    <jsp:include page="_form.jsp"/>
    <hr><hr>
    <jsp:include page="_table.jsp"/>
</body>
</html>
