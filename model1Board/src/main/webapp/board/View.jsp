<%@page import="dto.Board"%>
<%@page import="model.BoardDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
    
<%
    
    String numParam = request.getParameter("num");
    if (numParam == null || numParam.isBlank()) {
        response.sendRedirect("List.jsp");
        return;
    }

    int num;
    try {
        num = Integer.parseInt(numParam);
    } catch (NumberFormatException e) {
        response.sendRedirect("List.jsp");
        return;
    }

    BoardDAO dao=new BoardDAO();
    dao.updateVisitcount(num);
    Board board=dao.getBoard(num);
    dao.close();

    if (board == null) {
        response.sendRedirect("List.jsp");
        return;
    }
    pageContext.setAttribute("board", board);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:include page="../inc/Header.jsp"/>
<table>
    <tr><td>번호</td><td>${board.num}</td></tr>
    <tr><td>제목</td><td>${board.title}</td></tr>
    <tr><td>내용</td><td>${board.content}</td></tr>
    <tr><td>작성자</td><td>${board.id}</td></tr>
    <tr><td>작성일</td><td>${board.postdate}</td></tr>
    <tr><td>조회수</td><td>${board.visitcount}</td></tr>
    <tr><td colspan="2">
        <c:if test="${(not empty UserId)&& (UserId eq board.id) }">
            <button type="button" onclick="location.href='Modify.jsp?num=${board.num}';">수정하기</button>
            <button type="button" onclick="location.href='Remove.jsp?num=${board.num}';">삭제하기</button>
        </c:if>
        <button type="button" onclick="location.href='List.jsp'">목록보기</button>
    </td></tr>
</table>

</body>
</html>
