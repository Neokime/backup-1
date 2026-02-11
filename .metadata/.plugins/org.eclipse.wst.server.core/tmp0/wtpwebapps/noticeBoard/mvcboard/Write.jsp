<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>파일첨부형 게시판 - 글쓰기</title></head>
<body>
<h2>글쓰기</h2>

<form method="post" action="./write.do" enctype="multipart/form-data">
  <table border="1" width="80%" cellpadding="6">
    <tr>
      <th width="15%">작성자</th>
      <td><input type="text" name="name" required></td>
    </tr>
    <tr>
      <th>제목</th>
      <td><input type="text" name="title" required style="width:95%"></td>
    </tr>
    <tr>
      <th>내용</th>
      <td><textarea name="content" rows="10" style="width:95%" required></textarea></td>
    </tr>
    <tr>
      <th>패스워드</th>
      <td><input type="password" name="pass" required></td>
    </tr>
    <tr>
      <th>첨부파일</th>
      <td><input type="file" name="ofile"></td>
    </tr>
  </table>

  <p style="width:80%; text-align:right">
    <button type="submit">등록</button>
    <button type="button" onclick="location.href='./list.do'">목록</button>
  </p>
</form>
</body>
</html>
