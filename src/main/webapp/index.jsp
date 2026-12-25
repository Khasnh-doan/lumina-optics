<%@ page contentType="text/html;charset=UTF-8"%>
<%
    com.kinhmat.model.User u=(com.kinhmat.model.User)session.getAttribute("loginUser");
    if(u!=null&&u.isAdmin()) response.sendRedirect("admin/dashboard");
    else response.sendRedirect("shop");
%>
