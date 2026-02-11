<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ taglib prefix="c" uri="jakarta.tags.core" %>
 <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<h2>문자열을 숫자로 변경</h2>
	<c:set var="num2" value="6.789.01"/>
	<fmt:parseNumber value="${num2 }" pattern="00,000.000" var="printNum3"/>
    ${printNum3 }<br>
    <fmt:parseNumber value="${num2 }" integerOnly="true" var="printNum4"/>
    ${printNum4 }<br>


<h2>숫자 포맷 설정</h2>
<c:set var="num1" value="12345"/>
콤마O : <fmt:formatNumber value="${num1 }"/><br>
콤마X : <fmt:formatNumber value="${num1 }" groupingUsed="false"/><br>
<fmt:formatNumber value="${num1 }" type="currency" var="printNum1"/>
통화기호 ${printNum1 }<br>

콤마O : <fmt:formatNumber value="${num1 }" type="percent" var="printNum2"/>
퍼센터 : ${printNum2 }<br>



</body>
</html>