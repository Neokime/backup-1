<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>파일첨부형 게시판 - 수정</title></head>
<body>
<h2>글 수정</h2>

<form method="post" action="./update.do" enctype="multipart/form-data">
  <input type="hidden" name="idx" value="${dto.idx}">
  <table border="1" width="80%" cellpadding="6">
    <tr>
      <th width="15%">작성자</th>
      <td><input type="text" value="${dto.name}" disabled></td>
    </tr>
    <tr>
      <th>제목</th>
      <td><input type="text" name="title" value="${dto.title}" style="width:95%" required></td>
    </tr>
    <tr>
      <th>내용</th>
      <td><textarea name="content" rows="10" style="width:95%" required>${dto.content}</textarea></td>
    </tr>
    <tr>
      <th>기존 첨부</th>
      <td>
        <c:choose>
          <c:when test="${not empty dto.ofile}">${dto.ofile}</c:when>
          <c:otherwise>-</c:otherwise>
        </c:choose>
        <br/>새 파일: <input type="file" name="ofile">
        <input type="hidden" name="sfile_old" value="${dto.sfile}">
        <input type="hidden" name="ofile_old" value="${dto.ofile}">
      </td>
    </tr>
  </table>

  <p style="width:80%; text-align:right">
    <button type="submit">저장</button>
    <button type="button" onclick="location.href='./view.do?idx=${dto.idx}'">취소</button>
  </p>
</form>
</body>
</html>
