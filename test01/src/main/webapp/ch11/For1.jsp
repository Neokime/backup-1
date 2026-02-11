<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<c:forEach begin="1" end="10" var="i">
	  ${i } &nbsp;&nbsp;
	</c:forEach>
	
  <h2>varStatus 속성 살펴보기</h2>
  <table border="1" width="80%">
	<c:forEach begin="3" end="5" var="i" varStatus="loop">
	<tr>
		<td>count:${loop.count }</td>
		<td>index:${loop.index }</td>
		<td>current:${loop.current }</td>
		<td>first:${loop.first }</td>
		<td>last:${loop.last }</td>
		<td>i:${i }</td>
	</tr>
	</c:forEach>
  </table>
</body>
</html>