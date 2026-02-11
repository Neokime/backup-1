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
	<h2>로케일 설정</h2>
	<c:set var="today" value="<%=new java.util.Date() %>"/>
	한글로 설정 : <fmt:setLocale value="ko-kr"/>
	<fmt:formatNumber value="10000" type="currency"/>
	<fmt:formatDate value="${today }"/><br>
	
	일어로 설정 : <fmt:setLocale value="ja-JP"/>
	<fmt:formatNumber value="10000" type="currency"/>
	<fmt:formatDate value="${today }"/><br>
	
	영어로 설정 : <fmt:setLocale value="en-US"/>
	<fmt:formatNumber value="10000" type="currency"/>
	<fmt:formatDate value="${today }"/><br>
</body>
</html>