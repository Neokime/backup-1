<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%
//세션삭제 : 방법1
session.removeAttribute("UserId");
session.removeAttribute("UserName");

//세션삭제 : 방법 2
session.invalidate();

response.sendRedirect("../board/List.jsp");

%>    
