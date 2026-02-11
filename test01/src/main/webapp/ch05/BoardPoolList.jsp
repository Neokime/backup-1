<%@page import="dto.Board"%>
<%@page import="java.util.ArrayList"%>
<%@page import="common.DBConnPool"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
    String sql="select * from board";
	DBConnPool pool=new DBConnPool();
    pool.ps=pool.con.prepareStatement(sql);
    pool.rs=pool.ps.executeQuery();
    
    ArrayList<Board> list=new ArrayList<>();
    
    while(pool.rs.next()){
    	Board b=new Board();
    	b.setNum(pool.rs.getInt("num"));
    	b.setTitle(pool.rs.getString("title"));
    	b.setContent(pool.rs.getString("content"));
    	b.setId(pool.rs.getString("id"));
    	b.setPostdate(pool.rs.getDate("Postdate"));
    	b.setVisitcount(pool.rs.getInt("visitcount"));
    	list.add(b);
    }
    
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
	for(int i=0;i<list.size();i++){
		out.println(list.get(i)+"<br>");
	}
%>
</body>
</html>