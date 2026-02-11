<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
  <jsp:useBean id="p1" class="dto.Person" scope="request"/>
  <jsp:setProperty property="name" value="홍길동" name="p1"/>
  <jsp:setProperty property="age" value="20" name="p1"/>
  
  <ul>
       <li>이름 : <jsp:getProperty property="name" name="p1"/></li>  
       <li>나이 : <jsp:getProperty property="age" name="p1"/></li>  
        
  
  </ul>
  <jsp:forward page="UseBeanSub.jsp"></jsp:forward>
</body>
</html>