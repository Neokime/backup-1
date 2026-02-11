<%@page import="dto.Person"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
	String rgbStr="Red, Green, Blue, Black";
	String[] rgba={"Red", "Green", "Blue", "Black"};
	ArrayList<Person> lists=new ArrayList<Person>();
	lists.add(new Person("맹사성",34));
	lists.add(new Person("장영실",30));
	lists.add(new Person("신숙주",54));
%>
	<h2>forTokens 사용</h2>
	<c:forTokens items="<%=rgbStr %>" delims="," var="color">
		<span style="color" :${color };">${color }</span>
	</c:forTokens>

    <c:set var="lists" value="<%=lists %>"/>
    <ul>
	<c:forEach items="${lists }" var="person">
		<li>이름 : ${person.name }, 나이 : ${person.age }</li>
	</c:forEach>
	</ul>
	<h2>for Each 사용</h2>
	<c:forEach items="<%=rgba %>" var="color">
		<span style="color :${color};">${color }</span>
	</c:forEach>
</body>
</html>