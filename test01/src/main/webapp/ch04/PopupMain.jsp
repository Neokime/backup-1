<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
String popupMode = "on";
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    div#popup{
    position:absolute; top:100px, Left:50px;color:yellow;
    width:270px;height:100px;background-color:gray;
    }
    div#popup>div{
    position:relative; background-color:#ffffff; top:0px;
    border:1px solid gray; padding:10px; color:black;
    }
</style>
<script
  src="https://code.jquery.com/jquery-3.7.1.slim.min.js"
  integrity="sha256-kmHvs0B+OpCW5GVHUNjv9rOmY0IvSIRcf7zGUDTDQM8="
  crossorigin="anonymous"></script>
  
  <script>
  $(function(){
	  $("#closeBtn").click(function(){
		$('#popup').hide();;  
	  });
  });
  </script>
</head>
<body>
<h2>팝업 메인 페이지</h2>
<%
    for(int i = 1; i < 10; i++) {
        out.println("현재 팝업창은 " + popupMode + " 상태입니다.<br>");
    }

    if(popupMode.equals("on")) {
%>
    <div id="popup">
        <h2 align="center">공지사항 팝업입니다.</h2>
        <div align="right">
            <form name="popFrm">
                <input type="checkbox" id="inactiveToday" value="1">
                <label for="inactiveToday">하루동안 열지 않음</label>
                <br>
                <input type="button" value="닫기" id="closeBtn">
            </form>
        </div>
    </div>	   
<%    	
    }
%>
</body>
</html>
