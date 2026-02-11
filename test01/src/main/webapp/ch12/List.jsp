<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<table border="1" width="80%">
	<tr>
		<th>번호</th>
		<th>제목</th>
		<th>작성자</th>
		<th>작성일</th>
		<th>조회수</th>
	</tr>
	<c:forEach items="${lists }" var="board">
		<tr>
			<td>${board.num }</td>
			<td>${board.title }</td>
			<td>${board.id }</td>
			<td>${board.postdate }</td>
			<td>${board.visitcount }</td>
		</tr>
	</c:forEach>
</table>
</body>
</html>