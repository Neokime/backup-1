<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>로그인 성공</h2>
<%=session.getAttribute("id") %>님 환영합니다.
logout(<%=session.getAttribute("id") %>)
<ul>
  <li><%=request.getAttribute("aa") %></li>
  <li><%=request.getAttribute("id") %></li>

</ul>
<%
   request.removeAttribute("aa");
%>
<ul>
  <li><%=request.getAttribute("aa") %></li>
  <li><%=request.getAttribute("id") %></li>

</ul>
</body>
</html>