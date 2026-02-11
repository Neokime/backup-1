<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>페이지 이동 후 session 영역의 속성 읽기</h2>
<%
//String requestString=request.getAttribute("requestString").toString();
ArrayList<String> list=(ArrayList<String>) session.getAttribute("lists");
for(String str:list){
	out.print(str+"<br/>");
}
%>
<%-- request 객체 문자열 : <%=requestString %>--%>
</body>
</html>