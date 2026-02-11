<%@page import="common.JDBConnect"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
	String id="test01";
	String pass="1111";
	String name="테스트1회원";
	JDBConnect jdbc=new JDBConnect();
	String sql="insert into member(id,pass,name) values(?,?,?)";
	jdbc.ps=jdbc.con.prepareStatement(sql);
	jdbc.ps.setString(1,id);
	jdbc.ps.setString(2,pass);
	jdbc.ps.setString(3,name);
	
	int result=jdbc.ps.executeUpdate();
	out.println(result+"행이 입력되었습니다.");
	jdbc.close();
%>
</body>
</html>