<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>파일첨부형 게시판 - 목록</title></head>
<body>
<h2>파일 첨부형 게시판 : 목록보기</h2>

<form method="get" action="./list.do">
  <table border="1" width="80%">
    <tr>
      <td align="center">
        <select name="searchField">
          <option value="title"   <c:if test="${map.searchField eq 'title'}">selected</c:if>>제목</option>
          <option value="content" <c:if test="${map.searchField eq 'content'}">selected</c:if>>내용</option>
          <option value="name"    <c:if test="${map.searchField eq 'name'}">selected</c:if>>작성자</option>
        </select>
        <input type="text" name="searchWord" value="${map.searchWord}">
        <input type="submit" value="검색">
      </td>
    </tr>
  </table>
</form>

<table border="1" width="80%" cellpadding="6">
  <tr>
    <th width="8%">번호</th>
    <th width="8">제목</th>
    <th width="15%">작성자</th>
    <th width="10%">조회수</th>
    <th width="18%">작성일</th>
    <th width="8%">첨부</th>
  </tr>

  <c:forEach var="board" items="${boardList}">
    <tr>
      <td align="center">${board.idx}</td>
      <td><a href="./view.do?idx=${board.idx}">${board.title}</a></td>
      <td align="center">${board.name}</td>
      <td align="center">${board.visitcount}</td>
      <td align="center"><fmt:formatDate value="${board.postdate}" pattern="yyyy-MM-dd HH:mm"/></td>
      <td align="center">
        <c:choose>
          <c:when test="${not empty board.ofile}">
            ${board.ofile}
            &nbsp;<a href="./download.do?ofile=${board.ofile}&sfile=${board.sfile}&idx=${board.idx}">[Down]</a>
          </c:when>
          <c:otherwise>-</c:otherwise>
        </c:choose>
      </td>
    </tr>
  </c:forEach>

  <c:if test="${empty boardList}">
    <tr><td colspan="6" align="center">등록된 게시글이 없습니다.</td></tr>
  </c:if>
</table>

<table width="80%">
  <tr>
    <td align="right">
      <button type="button" onclick="location.href='./write.do'">글쓰기</button>
    </td>
  </tr>
</table>
</body>
</html>
