<%@page import="java.util.HashMap"%>
<%@page import="dto.Person"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
Map<String,Person> maps=new HashMap<>();
maps.put("action1", new Person("김유신",20));
maps.put("action2", new Person("이순신", 33));
application.setAttribute("maps", maps);

%>
</body>
</html>