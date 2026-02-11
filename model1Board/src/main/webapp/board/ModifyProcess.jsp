<%@page import="model.BoardDAO"%>
<%@page import="dto.Board"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 <%
 	Board board=new Board();
 	BoardDAO dao=new BoardDAO();
 	board.setNum(Integer.parseInt(request.getParameter("num")));
 	board.setTitle(request.getParameter("title"));
 	board.setContent(request.getParameter("content"));
 	int result=dao.updateBoard(board);
 	dao.close();
 	
 	if(result==1){
 		response.sendRedirect("View.jsp?num="+board.getNum());
 	}else{
 		response.sendRedirect("Modify.jsp?num="+board.getNum());
 	}
 %>