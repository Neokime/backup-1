<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>파일첨부형 게시판 - 상세</title></head>
<body>
<h2>게시글 상세보기</h2>

<table border="1" width="80%" cellpadding="6">
  <tr>
    <th width="15%">번호</th>
    <td>${dto.idx}</td>
    <th width="15%">조회수</th>
    <td>${dto.visitcount}</td>
  </tr>
  <tr>
    <th>제목</th>
    <td colspan="3">${dto.title}</td>
  </tr>
  <tr>
    <th>작성자</th>
    <td>${dto.name}</td>
    <th>작성일</th>
    <td><fmt:formatDate value="${dto.postdate}" pattern="yyyy-MM-dd HH:mm"/></td>
  </tr>
  <tr>
    <th>내용</th>
    <td colspan="3" style="white-space:pre-wrap">${dto.content}</td>
  </tr>
  <tr>
    <th>첨부</th>
    <td colspan="3">
      <c:choose>
        <c:when test="${not empty dto.ofile}">
          ${dto.ofile}
          &nbsp;<a href="./download.do?ofile=${dto.ofile}&sfile=${dto.sfile}&idx=${dto.idx}">[Down]</a>
        </c:when>
        <c:otherwise>-</c:otherwise>
      </c:choose>
    </td>
  </tr>
</table>

<p style="width:80%; text-align:right">
  <button type="button" onclick="location.href='./edit.do?idx=${dto.idx}'">수정</button>
  <button type="button" onclick="location.href='./pass.do?mode=delete&idx=${dto.idx}'">삭제</button>
  <button type="button" onclick="location.href='./list.do'">목록</button>
</p>
</body>
</html>
