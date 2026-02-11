<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:include page="../inc/Header.jsp"/>

<h2>글작성 폼</h2>
<form action="WriteProcess.jsp" method="post">
	제목 : <input type="text" name="title"><br>
	작성자 : <input type="text" name="id" value="<%=session.getAttribute("UserId") %>"><br>
	내용 : <textarea rows="5" cols="30" name="content"></textarea><br>
	<input type="submit" value="글저장">
</form>
</body>
</html>