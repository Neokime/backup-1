<%@page import="dto.Member"%>
<%@page import="model.MemberDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
	String id=request.getParameter("id");
	String pass=request.getParameter("pass");
	MemberDAO dao=new MemberDAO();
	Member member=dao.getMember(id,pass);
	dao.close();
	
	if(member==null){
		request.getRequestDispatcher("LoginForm.jsp");
	
	}else{
		session.setAttribute("UserId", member.getId());
		session.setAttribute("UserName", member.getName());
		response.sendRedirect("../board/List.jsp");
		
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