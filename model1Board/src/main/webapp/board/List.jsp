<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>
<%@page import="dto.Board"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.BoardDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
    
 <%
 	BoardDAO dao=new BoardDAO();
 	Map<String, Object> param=new HashMap<String, Object>();
 	String searchField=request.getParameter("searchField");
 	String searchWord=request.getParameter("searchWord");
 	if(searchWord !=null){
 		param.put("searchField", searchField);
 		param.put("searchWord", searchWord);
 	}
 	
 	ArrayList<Board> list=dao.boardList(param);
 	dao.close();
 	pageContext.setAttribute("boardList", list);
 	
 %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:include page="../inc/Header.jsp"/>
<h2>게시판 목록 페이지</h2>

<form method="get">
<table border="1" width="80%">
	<tr>
		<td align="center">
			<select name="searchField">
				<option value="title" <c:if test="${param.searchField eq 'title'}">selected</c:if> >제목</option>
				<option value="content" <c:if test="${param.searchField eq 'content'}">selected</c:if> >내용</option>
			</select>
			<input type="text" name="searchWord" value=${param.searchWord}>
			<input type="submit" value="검색하기">
		</td>
	</tr>
</table>
</form>
<table border="1" width="80%">
	<tr>
		<td>번호</td>
		<td>제목</td>
		<td>작성자</td>
		<td>작성일</td>
		<td>조회수</td>
	</tr>
	
	<c:forEach items="${boardList }" var="board">
	<tr>
		<td>${board.num}</td>
		<td><a href="View.jsp?num=${board.num}">${board.title}</a></td>
		<td>${board.id }</td>
		<td>${board.postdate }</td>
		<td>${board.visitcount}</td>
	</tr>
	</c:forEach>
	
</table>
</body>
</html>