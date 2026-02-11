


<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<table>
	<tr>


	<td>
	<% if(session.getAttribute("UserId")==null){ %>
	   <a href="../member/LoginForm.jsp">로그인</a>
	<% } else{ %>
       <a href="../member/Logout.jsp">로그아웃(<%=session.getAttribute("UserId") %>)</a>	
       
    <%}  %>
	
	</td>
	<td><a href="../board/List.jsp">게시판 목록보기</a></td>
	<% if(session.getAttribute("UserId")!=null){ %>
	
	<td><a href="../board/WriteForm.jsp">글작성</a>
	</tr>
   <%} %>
</table>
</body>
</html>