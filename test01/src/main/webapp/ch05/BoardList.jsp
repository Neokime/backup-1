<%@page import="java.util.Date"%>
<%@page import="dto.Board"%>
<%@page import="java.util.ArrayList"%>
<%@page import="common.JDBConnect"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 <%
 	JDBConnect jdbc=new JDBConnect();
 	jdbc.ps=jdbc.con.prepareStatement("select * from board");
 	jdbc.rs=jdbc.ps.executeQuery();
 	ArrayList<Board> boardList=new ArrayList<>();
 	while(jdbc.rs.next()){
 		int num=jdbc.rs.getInt("num");
 		String title=jdbc.rs.getString("title");
 		String content=jdbc.rs.getString("content");
 		String id=jdbc.rs.getString("id");
 		Date postdate=jdbc.rs.getDate("Postdate");
 		int visitcount=jdbc.rs.getInt("visitcount");
 		
 		Board b=new Board();
 		b.setNum(num);
 		b.setTitle(title);
 		b.setContent(content);
 		b.setId(id);
 		b.setPostdate(postdate);
 		b.setVisitcount(visitcount);
 		boardList.add(b);
 		
 	}
 	jdbc.close();
 %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Board List Page</h2>

<%
    for(int i=0; i<boardList.size(); i++){
    	out.println(boardList.get(i)+"<br>");
    }
%>
</body>
</html>