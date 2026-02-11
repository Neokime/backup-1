<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>비밀번호 확인</title></head>
<body>
<h2>비밀번호 확인</h2>

<form method="post" action="./pass.do">
  <input type="hidden" name="idx"  value="${param.idx}">
  <input type="hidden" name="mode" value="${param.mode}"><!-- edit | delete -->
  <table border="1" width="50%" cellpadding="6">
    <tr>
      <th width="30%">게시글 번호</th>
      <td>${param.idx}</td>
    </tr>
    <tr>
      <th>비밀번호</th>
      <td><input type="password" name="pass" required></td>
    </tr>
  </table>

  <p style="width:50%; text-align:right">
    <button type="submit">확인</button>
    <button type="button" onclick="history.back()">취소</button>
  </p>
</form>
</body>
</html>
