<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>파일첨부형 게시판 : 상세보기</h2>
<table>
	<tr><td>번호</td><td>${dto.idx }</td></tr>
	<tr><td>작성자</td><td>${dto.name }</td></tr>
	<tr><td>작성일</td><td>${dto.postdate }</td></tr>
	<tr><td>조회수</td><td>${dto.visitcount }</td></tr>
	<tr><td>제목</td><td>${dto.title }</td></tr>
	<tr><td>내용</td><td>${dto.content }</td></tr>
	<tr><td>첨부파일</td><td>${dto.ofile }</td></tr>
	<tr><td>다운로드 수</td><td>${dto.downcount}</td></tr>
</table>
</body>
</html>