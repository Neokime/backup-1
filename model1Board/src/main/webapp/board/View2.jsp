<%@page import="dto.Board"%>
<%@page import="model.BoardDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
	int num=Integer.parseInt(request.getParameter("num"));
	BoardDAO dao=new BoardDAO();
	dao.updateVisitcount(num);
	Board board=dao.getBoard(num);
	dao.close();
	
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:include page="../inc/Header.jsp"/>
<table>
	<tr><td>번호</td><td><%=board.getNum() %></td></tr>
	<tr><td>제목</td><td><%= board.getTitle()%></td></tr>
	<tr><td>내용</td><td><%= board.getContent() %></td></tr>
	<tr><td>작성자</td><td><%=board.getId() %></td></tr>
	<tr><td>작성일</td><td><%=board.getPostdate() %></td></tr>
	<tr><td>조회수</td><td><%=board.getVisitcount() %></td></tr>
	<tr><td colspan="2">
	<%
		if(session.getAttribute("UserId") !=null 
			&& session.getAttribute("UserId").toString().equals(board.getId())){
	%>
	<button type="button" onclick="location.href='Modify.jsp?num=<%=board.getNum() %>';">
	수정하기
	</button>
	<button type="button" onclick="location.href='Remove.jsp?num=<%=board.getNum() %>';">
	삭제하기
	</button>
	<% } %>
	
	<button type="button" onclick="location.href='List.jsp'">목록보기</button>
	</td></tr>
</table>

</body>
</html>