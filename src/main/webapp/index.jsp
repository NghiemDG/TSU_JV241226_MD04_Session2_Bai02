<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>JSP - Hello World</title>
</head>
<body>
<h1><%= "Nhập tuổi của bạn" %>
</h1>
<br/>
<form method="get" action="index">
<input type="number" name="age" placeholder="Nhập tuổi của bạn">
    <button type="submit">Kiểm tra</button>
</form>
<h1>Tuổi của bạn là ${age}</h1>
<c:choose>
    <c:when test="${age < 12 }">
        <h1> Bạn là trẻ em </h1>
    </c:when>
    <c:when test="${age >= 12 && age <18}">
        <h1> Bạn là thiếu niên </h1>
    </c:when>
    <c:when test="${age >18 }">
        <h1> Bạn là người trưởng thành </h1>
    </c:when>
</c:choose>
</body>
</html>