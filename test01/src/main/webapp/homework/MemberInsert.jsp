<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Member Insert</title>
</head>
<body>
<form action="<%=request.getContextPath()%>/homework/MemberSave.jsp" method="post">
id : <input type="text" name="id"><br>
pass : <input type="password" name="pass"><br>
name : <input type="text" name="name"><br>
<input type="submit" value="저장"><br>
</form>
</body>
</html>
