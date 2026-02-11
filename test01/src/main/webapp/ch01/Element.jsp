<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%!
int num = 10;
public int add(int num1, int num2) {
    return num1 + num2;
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>덧셈 결과 페이지</title>
</head>
<body>
<%
    int num2 = 5; 
    int result1 = add(num, num2);
    int result2 = add(10, 5);
%>

덧셈 결과1 : <%= result1 %>  <br/>
덧셈 결과2 : <%= add(5, 6) %>  <br/>

</body>
</html>
