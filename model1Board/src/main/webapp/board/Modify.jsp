<%@page import="dto.Board"%>
<%@page import="model.BoardDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%
	int num=Integer.parseInt(request.getParameter("num"));
	BoardDAO dao=new BoardDAO();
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

<h2>글수정 폼</h2>
<form action="ModifyProcess.jsp" method="post">
	<input type="hidden" name="num" value="<%=board.getNum() %>">
	제목 : <input type="text" name="title" value="<%=board.getTitle() %>"><br>
	작성자 : <input type="text" name="id" value="<%=session.getAttribute("UserId") %>" readonly><br>
	내용 : <textarea rows="5" cols="30" name="content">
	<%=board.getContent() %>
	</textarea><br>
	<input type="submit" value="글수정">
</form>
</body>
</html>






