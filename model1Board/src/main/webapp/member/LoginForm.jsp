<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Login Form</h2>
<%
if (session.getAttribute("UserId") == null) {
%>
<script type="text/javascript">
function validateForm(form){
	if(!form.id.value){
		alert("아이디를 입력하세요");
		form.user_id.focus();
		return false;
	}
	if(!form.pass.value){
		alert("패스워드를 입력하세요");
		form.user_pw.focus();
		return false;
	}
	return true;
}
</script>

<form action="LoginProcess.jsp" method="post" name="loginFrm"
    onsubmit="return validateForm(this)">
	아이디 : <input type="text" name="id"><br>
	패스워드 : <input type="password" name="pass"><br>
	<input type="submit" value="로그인하기">
	<input type="button" value="회원가입" onclick="location.href='JoinForm.jsp'">
</form>

<%
} else {
%>
	<%= session.getAttribute("UserName") %>회원님, 로그인 하셨습니다<br>
	<a href="Logout.jsp">로그아웃</a>
	<a href="List.jsp">게시물 목록보기</a>
<%
}
%>
</body>
</html>