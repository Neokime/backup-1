<%@page import="dto.Person"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%
    int pInteger2=(Integer)(pageContext.getAttribute("pageInteger"));
    String pString2=pageContext.getAttribute("pageString").toString();
    Person pPerson2=(Person)pageContext.getAttribute("pagePerson");
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Page Include</h2>
<ul>
  <li>Integer 객체 : <%=pInteger2 %></li>
  <li>String 객체 : <%=pString2 %></li>
  <li>Person 객체 : <%=pPerson2 %></li>
</ul>
<hr>
</body>
</html>