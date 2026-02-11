<%@page import="utils.JSFunction"%>
<%@page import="common.JDBConnect"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
request.setCharacterEncoding("UTF-8");

String title = request.getParameter("title");
String content = request.getParameter("content");
String id = request.getParameter("id");

if(title == null || title.trim().isEmpty() ||
   content == null || content.trim().isEmpty() ||
   id == null || id.trim().isEmpty()){
    request.setAttribute("msg", "필수값 누락");
    request.getRequestDispatcher("BoardInsert.jsp").forward(request, response);
    return;
}

String sql = "insert into board(num,title,content,id) values(seq_board_num.nextval,?,?,?)";

JDBConnect jdbc = new JDBConnect();
jdbc.ps = jdbc.con.prepareStatement(sql);
jdbc.ps.setString(1, title);
jdbc.ps.setString(2, content);
jdbc.ps.setString(3, id);
int result = jdbc.ps.executeUpdate();
jdbc.close();

if(result == 1){
    String servletPath = request.getServletPath();
    int slash = servletPath.lastIndexOf('/');
    String dir = (slash >= 0) ? servletPath.substring(0, slash) : "";
    response.sendRedirect(request.getContextPath() + dir + "/BoardList.jsp");
} else {
    request.setAttribute("msg", "데이터 저장 실패");
    request.getRequestDispatcher("BoardInsert.jsp").forward(request, response);
}
%>
