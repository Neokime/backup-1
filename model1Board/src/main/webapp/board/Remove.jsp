<%@page import="model.BoardDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
	int num=Integer.parseInt(request.getParameter("num"));
	BoardDAO dao=new BoardDAO();
	int result=dao.deleteBoard(num);
	dao.close();
	if(result==1){
		response.sendRedirect("List.jsp");
	}else{
		response.sendRedirect("View.jsp?num="+num);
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