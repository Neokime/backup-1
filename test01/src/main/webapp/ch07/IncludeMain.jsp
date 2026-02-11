<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
    String outerPath1="./inc/OuterPage1.jsp";
	String outerPath2="./inc/OuterPage2.jsp";
	pageContext.setAttribute("pAttr", "동명왕");
	request.setAttribute("rAttr","온조왕");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h2>지시어와 액션태그 동작방식 비교</h2>
	<h3>지시어로 페이지 포함하기</h3>
	<%@ include file="./inc/OuterPage1.jsp" %>
	<%-- <%@ include file=<%=outerPage2 %> %>--%>
	
	<h3>액션태그로 페이지 포함하기</h3>
	<jsp:include page="./inc/OuterPage1.jsp"/>
	<jsp:include page="<%=outerPath2 %>"></jsp:include>
	
	외부에서 선언한 변수1: <%=newVar1 %>
	<%-- 외부에서 선언한 변수2: <%=newVar2 %>--%>
</body>
</html>