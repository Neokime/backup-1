<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<c:set var="number" value="100"/>
<c:set var="str1" value="JSP"/>

<c:if test="${number mod 2 eq 0}" var="result">
	${number }는 짝수입니다<br>
</c:if>
result1 : ${result1 }<br>
<c:if test="${str1 eq 'Java' }" var="result2">
	문자열은 Java입니다.<br>
</c:if>
result2 : ${result2 }<br>

<c:if test="${not result2 }">
	'Java'가 아닙니다.<br>
</c:if>
</body>
</html>