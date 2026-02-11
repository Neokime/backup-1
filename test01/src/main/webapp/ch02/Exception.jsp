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
    int status=response.getStatus();
if(status ==404){
	out.println("404 에러 발생<br>");
	out.println("경로를 찾지 못함<br>");
}else if(status==405){
	out.println("405 에러 발생<br>");
	out.println("요청방식 오류<br>");
}else if(status==500){
	out.println("500 에러 발생<br>");
	out.println("소스코드 오류<br>");	
}
%>
</body>
</html>