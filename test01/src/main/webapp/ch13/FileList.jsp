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
<h2>File List page</h2>
<table border="1" width="80%">
	<tr>
		<th>제목</th>
		<th>카테고리</th>
		<th>원본파일명</th>
		<th>저장된 파일명</th>
		<th>작성일</th>
	</tr>
	<c:forEach items="${fileList }" var="dto">
		<tr>
			<td>${dto.title }</td>
			<td>${dto.cate }</td>
			<td><a href="/test01/Download.do?oName=${dto.ofile }&sName=${dto.sfile}"> ${dto.ofile }</a></td>
			<td>${dto.sfile }</td>
			<td>${dto.postdate }</td>
		</tr>
	</c:forEach>
</table>
</body>
</html>