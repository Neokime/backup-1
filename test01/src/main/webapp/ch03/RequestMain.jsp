<%@page import="dto.Person"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%
    request.setAttribute("requestString", "request 영역의 문자열");
    request.setAttribute("requestPerson", new Person("안중근",31));
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<ul>
    <li>String 객체 : <%=request.getAttribute("requestString") %></li>
    <li>Person 객체 : <%=request.getAttribute("requestPerson") %></li>
    
     
</ul>

<%
   request.getRequestDispatcher("requestForward.jsp").forward(request, response);
%>
</body>
</html>