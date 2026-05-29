<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="../WEB-INF/header.html" %>

ようこそ、${sessionScope.lastName}さん！

<p><input type="submit" value="修正"</p>
<p><input type="submit" value="削除"</p>

<form action="login-in.jsp" method="post">
	<p><input type="submit" value="ログアウト"</p>
</form>

<%@ include file="../WEB-INF/footer.html" %>
