<%@page import="dto.Person"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
pageContext.setAttribute("pageInteger", 1000);
pageContext.setAttribute("pageString", "페이지 영역으로 문자열");
pageContext.setAttribute("pagePerson", new Person("한석봉", 20));
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>메인 페이지</title>
</head>
<body>
<%@ include file="PageInclude.jsp" %>


<%
int pInteger = (Integer) pageContext.getAttribute("pageInteger");
String pString = (String) pageContext.getAttribute("pageString");
Person pPerson = (Person) pageContext.getAttribute("pagePerson");
%>
<ul>
  <li>Integer 객체 : <%= pInteger %></li>
  <li>String 객체 : <%= pString %></li>
  <li>Person 객체 : <%= pPerson %></li>
</ul>
</body>
</html>
