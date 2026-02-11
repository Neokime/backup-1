<%@page import="common.MysqlConnect"%>
<%@page import="java.util.Date"%>
<%@page import="dto.Member"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
MysqlConnect jdbc = new MysqlConnect();
ArrayList<Member> memberList = new ArrayList<Member>();
try {
    jdbc.ps = jdbc.con.prepareStatement("SELECT id, pass, name, regidate FROM member ORDER BY regidate DESC");
    jdbc.rs = jdbc.ps.executeQuery();
    while (jdbc.rs.next()) {
        String id = jdbc.rs.getString("id");
        String pass = jdbc.rs.getString("pass");
        String name = jdbc.rs.getString("name");
        Date regidate = jdbc.rs.getTimestamp("regidate");
        Member m = new Member();
        m.setId(id);
        m.setPass(pass);
        m.setName(name);
        m.setRegidate(regidate);
        memberList.add(m);
    }
} catch(Exception e){
    e.printStackTrace();
} finally {
    jdbc.close();
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Member List</title>
</head>
<body>
<h2>회원 목록</h2>
<%
for (int i = 0; i < memberList.size(); i++) {
    out.println(memberList.get(i) + "<br>");
}
%>

</body>
</html>
