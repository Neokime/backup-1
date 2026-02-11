<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
	
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<ul>
    <li>page 영역 : <%=pageContext.setAttribute("pArr","김유신")%></li>
	<li>page 영역 : <%=request.setAttribute("rArr","계백")%></li>
</ul>

</body>
</html>