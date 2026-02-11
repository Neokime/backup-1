<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<h2>1. 클라이언트와 서버의 환경정보 읽기</h2>
<a href="./RequestWebInfo.jsp?eng=Hello&han=안녕">Get 방식 전송</a>
<br/>
<br/>

<h2>HTTP 헤더 정보 읽기</h2>
<a href="RequestHeader.jsp">요청 헤더 정보 읽기</a>
<br>
<br>

<form action="RequestWebInfo.jsp"method="post">
영어 : <input type="text" name="eng" value="Bye"><br/>
한글 : <input type="text" name="han" value="잘가"><br/>
<input type="submit" value="POST 방식 전송"> 

</form>

<br/>
<br/>

<form action="RequestWebInfo.jsp"method="get">
영어 : <input type="text" name="eng" value="Bye"><br/>
한글 : <input type="text" name="han" value="잘가"><br/>
<input type="submit" value="get 방식 전송"> 
</form>

<br/>
<br/>

<form action="RequestParameter.jsp"method="get">
    아이디 : <input type="text" name="id"><br/>
    비밀번호 : <input type="password" name="password">
    성별  :
        <input type="radio" name="gender" value="man">남자
        <input type="radio" name="gender" value="woman" checked="checked">여자<br/>
        관심사항:
        <input type="checkbox" name="favo" value="eco">경제
        <input type="checkbox" name="favo" value="pol">정치
        <input type="checkbox" name="favo" value="ent">연예
        <br/>
        직업: 
        <select name="job">
        <option value="1">회사원</option>
        <option value="2">학생</option>
        <option value="3">군인</option>
        <option value="4">소방관</option>
        
        </select>
        자기소개:
        <textarea rows="5" cols="30" name="intro"></textarea>
        <br/>

         <input type="submit" value="전송하기"> 
</form>
</body>
</html>