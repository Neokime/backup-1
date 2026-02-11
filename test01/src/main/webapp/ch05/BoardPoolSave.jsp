<%@page import="common.DBConnPool"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 <%
	 String title=request.getParameter("title");
	 String content=request.getParameter("content");
	 String id=request.getParameter("id");
	 
	 String sql="insert into board(num,title,content,id) values(seq_board_num.nextval?,?,?)";
	 
	 DBConnPool pool=new DBConnPool();
	 
	 DBConnPool jdbc=new DBConnPool();
	    pool.ps=jdbc.con.prepareStatement(sql);
	    pool.ps.setString(1,title);
	    pool.ps.setString(2,content);
	    pool.ps.setString(3,id);
	    int result=pool.ps.executeUpdate();
	    pool.close();
	    
	    if(result==1){
	    	response.sendRedirect("BoardPoolList.jsp");
	    	
	    }else{
	    	request.getRequestDispatcher("BoardInser.jsp").forward(request,response);
	    }
 %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>