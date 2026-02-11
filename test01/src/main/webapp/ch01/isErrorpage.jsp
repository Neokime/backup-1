<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isErrorPage="true"
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>에러 페이지</title>
</head>
<body>
<h2>서비스 중 오류 발생</h2>
<p>
    오류 종류: <%= exception.getClass().getName() %><br>
    오류 메시지: <%= exception.getMessage() %><br>
</p>
</body>
</html>
