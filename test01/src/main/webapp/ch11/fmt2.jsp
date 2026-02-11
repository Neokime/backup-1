<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<c:set var="today" value="<%=new java.util.Date() %>"/>
	<h2>타임존 설정</h2>
	<fmt:timeZone value="Asia/seoul"><br>
	<fmt:formatDate value="${today }" type="both" pattern="yyyy-MM-dd HH:mm:ss"/><br>
	</fmt:timeZone>
	
	<h2>날짜,시간 둘다 표시</h2>
	both :  <fmt:formatDate value="${today }" type="both" dateStyle="full"/><br>
	pattern 지정 : <fmt:formatDate value="${today }" type="both" pattern="yyyy-MM-dd HH:mm:ss"/><br>
	
	<h2>날짜 포맷</h2>
	${today }<br>
	full : <fmt:formatDate value="${today }" type="date" dateStyle="full"/><br>
	short : <fmt:formatDate value="${today }" type="date" dateStyle="short"/><br>
	long : <fmt:formatDate value="${today }" type="date" dateStyle="Long"/><br>
	default : <fmt:formatDate value="${today }" type="date" dateStyle="default"/><br>
	
	
	<h2>시간 포맷</h2>
	${today }<br>
	full : <fmt:formatDate value="${today }" type="time" dateStyle="full"/><br>
	short : <fmt:formatDate value="${today }" type="time" dateStyle="short"/><br>
	long : <fmt:formatDate value="${today }" type="time" dateStyle="Long"/><br>
	default : <fmt:formatDate value="${today }" type="time" dateStyle="default"/><br>
</body>
</html>