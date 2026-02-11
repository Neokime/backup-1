<%@page import="dto.MemberDTO"%>
<%@page import="dao.MemberDAO"%>


<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
	String userId=request.getParameter("user_id"); 
    String userPw=request.getParameter("user_pw"); 
    
    MemberDAO dao=new MemberDAO();
    MemberDTO memberDTO=dao.getMemberDTO(userId, userPw);
    
    if(memberDTO.getId() !=null){
    	//로그인 성공
    	session.setAttribute("UserId",memberDTO.getId());
    	session.setAttribute("UserName", memberDTO.getName());
    	response.sendRedirect("MemberLoginForm.jsp");
    }else{
    	request.setAttribute("LoginError", "로그인 오류입니다");
    	request.getRequestDispatcher("MemberLoginForm.jsp").forward(request, response);
    }
    
%>
