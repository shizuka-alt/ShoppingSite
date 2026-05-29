<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="../WEB-INF/header.html" %>

<form action="/ShoppingSite/LoginServlet" method="post">
<p>ID<input type="text" name="id"></p>
<p>パスワード<input type="password" name="password"></p>
<p><input type="submit" value="ログイン"></p>
<p><input type="submit" value="新規会員登録"></p>
</form>

<%@ include file="../WEB-INF/footer.html" %>
