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
<h2>List 컬렉션 이용하기</h2>
	<%
		ArrayList<Person> pList=new ArrayList<>();
		pList.add(new Person("성삼문",55));
		pList.add(new Person("박팽년",60));
		
	%>
	<c:set var="personList" value="<%=pList %>" scope="request"/>
	<ul>
	    <li>이름,나이 : ${requestScope.personList[0]}</li>
	    <li>이름,나이 : ${personList[1] }</li>
	</ul>

</body>
</html>