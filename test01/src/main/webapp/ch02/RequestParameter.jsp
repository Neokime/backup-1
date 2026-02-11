<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
	request.setCharacterEncoding("UTF-8");
	String id=request.getParameter("id");
	String password=request.getParameter("password");
	String gender=request.getParameter("gender");
	String[] favo=request.getParameterValues("favo");
	String favoStr="";
	if(favo !=null){
		for(int i=0; i<favo.length; i++){
			favoStr+=favo[i]+" ";
		}
	}
	
	String job=request.getParameter("job");
	String jobStr="";
	   switch(job){
		case  "1" : jobStr="회사원";break;	
		case  "2" : jobStr="군인";break;
		case  "3" : jobStr="학생";break;
		case  "4" : jobStr="교사";break;
	}
	 String intro=request.getParameter("intro");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
아이디 : <%=id %><br>
비밀번호 : <%=password %> <br>
성별 : <%=gender %><br>
관심분야 : <%=favoStr %><br>
직업 : <%=jobStr %><br>
자기소개 : <%=intro %><br>


</body>
</html>