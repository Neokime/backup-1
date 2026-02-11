<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>파일첨부형 게시판</title>
</head>
<body>
	<h2>파일 첨부형 게시판:목록보기</h2>
	<form method="get">
	<table border="1" width="80%">
		<tr>
			<td align="center">
				<select name="searchField">
				<option value="title" <c:if test="${map.searchField eq 'title'}">selected</c:if>>제목</option>
				<option value="content" <c:if test="${map.searchField eq 'content'}">selected</c:if>>내용</option>
				</select>
				<input type="text" name="searchWord" value="${map.searchWord}">
				<input type="submit" value="검색">	
			</td>
		</tr>	
	</table>
	</form>
	
	
	<table border="1" width="80%">
	<tr>
		<th width="10%">번호</th>
		<th width="*">제목</th>
		<th width="15%">작성자</th>
		<th width="10%">조회수</th>
		<th width="15%">작성일</th>
		<th width="8%">첨부</th>
	</tr>
	<c:forEach items="${boardList}" var="board">
	<tr>
		<td>${board.idx }</td>
		<td><a href="./view.do?idx=${board.idx}">${board.title }</a></td>
		<td>${board.name}</td>
		<td>${board.visitcount }</td>
		<td>${board.postdate }</td>
		<td><a href="">[Down]</a></td>
	</tr>	
	</c:forEach>
	</table>
	<table>
		<tr>
			<td align="right"><button onclick="location.href='./write.do'">글쓰기</button></td>
		</tr>
	</table>

</body>
</html>




