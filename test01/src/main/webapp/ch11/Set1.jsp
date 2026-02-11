<%@page import="dto.Person"%>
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
	<c:set var="num1" value="10"/>
	<c:set var="num2">20</c:set>
	<c:set var="person" value="<%=new Person(\"홍길동\",20)%>"/>
	<c:set var="person2" value="<%=new Person() %>"/>
	<c:set target="${person2 }"property="name" value="정약용"/>
	<c:set target="${person2 }"property="age" value="60"/>
	
	num1 : ${num1 }<br>
	num2 : ${num2 }<br>
	person2 : ${person2 }<br>
	person2 : ${person2.name } ${person2.age }<br>
	person: ${person} <br>
	person:${person.name } ${person.age }<br>
</body>
</html>