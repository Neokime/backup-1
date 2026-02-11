<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>파일첨부형 게시판: 글쓰기</h2>
<form name="writeFrm" method="post" action="./write.do" 
	enctype="multipart/form-data">
	<table>
		<tr>
			<td>작성자</td>
			<td><input type="text" name="name"></td>
		</tr>
		<tr>
			<td>제목</td>
			<td><input type="text" name="title"></td>
		</tr>
		<tr>
			<td>내용</td>
			<td><textarea style="width:90%;height:100px"" name="content"></textarea></td>
		</tr>
		<tr>
			<td>첨부 파일</td>
			<td><input type="file" name="ofile"></td>
		</tr>
		<tr>
			<td>비밀번호</td>
			<td><input type="password" name="pass"></td>
		</tr>
		<tr>
			<td colspan="2">
				<button type="submit">작성완료</button>
				<button type="reset">Reset</button>
				<button type="button" onclick="location.href='./list.do'">목록바로가기</button>
			</td>
			
		</tr>
	</table>
</form>
</body>
</html>