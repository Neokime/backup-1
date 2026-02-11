<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<c:set var="scopeVar" value="page value"></c:set>
	<c:set var="scopeVar" value="request value" scope="request"></c:set>
	<c:set var="scopeVar" value="Session value" scope="session"></c:set>
	<c:set var="scopeVar" value="Application value" scope="application"></c:set>
	
	<c:remove var="scopeVar" scope="session"/>
	
	<jsp:forward page="Remove2.jsp"/>
	
		page : ${pageCopeScope.scopeVar }<br>
		request : ${requestScope.scopeVar }<br>
		session : ${sessionScope.scopeVar }<br>
		application : ${applicationScope.scopeVar }<br>

</body>
</html>