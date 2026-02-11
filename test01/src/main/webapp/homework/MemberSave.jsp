<%@page import="common.MysqlConnect"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
request.setCharacterEncoding("UTF-8");
String id = request.getParameter("id");
String pass = request.getParameter("pass");
String name = request.getParameter("name");

if(id == null || id.trim().isEmpty() || pass == null || pass.trim().isEmpty() || name == null || name.trim().isEmpty()){
    response.sendRedirect(request.getContextPath() + "/homework/MemberInsert.jsp");
    return;
}

String sql = "INSERT INTO member(id, pass, name) VALUES (?, ?, ?)";
MysqlConnect jdbc = new MysqlConnect();
int result = 0;
try {
    jdbc.ps = jdbc.con.prepareStatement(sql);
    jdbc.ps.setString(1, id);
    jdbc.ps.setString(2, pass);
    jdbc.ps.setString(3, name);
    result = jdbc.ps.executeUpdate();
} catch(Exception e){
    e.printStackTrace();
} finally {
    jdbc.close();
}

if(result == 1){
    response.sendRedirect(request.getContextPath() + "/homework/MemberList.jsp");
} else {
    out.println("저장 실패");
}
%>
