<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
    SimpleDateFormat dateFormat = new SimpleDateFormat("HH:mm:ss");

    Date creationDate = new Date(session.getCreationTime());
    String creationTimeStr = dateFormat.format(creationDate);
    
    Date lastDate = new Date(session.getLastAccessedTime());
    String lastTimeStr = dateFormat.format(lastDate);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Session Test</title>
</head>
<body>
    <h2>Session Test</h2>
    <ul>
       <li>세션 유지 시간 : <%= session.getMaxInactiveInterval() %></li>
       <li>세션 아이디 : <%= session.getId() %></li>
       <li>최초 요청 시각 : <%= creationTimeStr %></li>
       <li>마지막 요청 시각 : <%= lastTimeStr %></li>
    </ul>
</body>
</html>
