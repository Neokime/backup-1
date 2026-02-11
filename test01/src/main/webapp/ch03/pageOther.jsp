<%@page import="dto.Person"%>
<%
int pInteger3 = (Integer) pageContext.getAttribute("pageInteger");
String pString3 = pageContext.getAttribute("pageString").toString();
Person pPerson3 = (Person) pageContext.getAttribute("pagePerson");
%>

<ul>
  <li>Integer 객체 : <%= pInteger3 %></li>
  <li>String 객체 : <%= pString3 %></li>
  <li>Person 객체 : <%= pPerson3 %></li>
</ul>
