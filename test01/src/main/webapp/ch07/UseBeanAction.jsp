<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:useBean id="person" class="dto.Person"/>
<jsp:setProperty property="*" name="person"/>

<ul>
       <li>이름 : <jsp:getProperty property="name" name="p1"/></li>  
       <li>나이 : <jsp:getProperty property="age" name="p1"/></li>  
        
        
        
  
  </ul>
</body>
</html>