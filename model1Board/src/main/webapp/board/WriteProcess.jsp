<%@page import="dto.Board"%>
<%@page import="model.BoardDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
	BoardDAO dao=new BoardDAO();
	Board board=new Board();
	board.setTitle(request.getParameter("title"));
	board.setContent(request.getParameter("content"));
	board.setId(request.getParameter("id"));
	int result=dao.insertBoard(board);
	dao.close();
	
	if(result==1){
		response.sendRedirect("List.jsp");
	}else{
		response.sendRedirect("WriteForm.jsp");
	}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>