<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>한 번 매핑으로 여러가지 요청 처리하기</h2>
${resultValue }<br>
<ol>
	<li>URI :${uri }</li>
	<li>요청명 :${commandStr }</li>
</ol>
<ul>
	<li><a href="../ch12/regist.one">회원가입</a></li>
	<li><a href="../ch12/login.one">로그인</a></li>
	<li><a href="../ch12/freeboard.one">자유게시판</a></li>
	
</ul>
</body>
</html>