<%-- 
    Document   : dashboard
    Created on : Mar 16, 2026, 6:03:41 PM
    Author     : nghmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Workshop 02</title>
    </head>
    <body>
        <%@include file="/WEB-INF/common/navbar.jspf" %>
        <div class="container">
            <div class="row" style="margin-top: 15px;">

                <div class="col-sm-3">
                    <div class="panel panel-primary">
                        <div class="panel-heading">Total Accounts</div>
                        <div class="panel-body">
                            <h2 style="margin:0;">${requestScope.totalAccounts}</h2>
                        </div>
                    </div>
                </div>

                <div class="col-sm-3">
                    <div class="panel panel-success">
                        <div class="panel-heading">Total Categories</div>
                        <div class="panel-body">
                            <h2 style="margin:0;">${requestScope.totalCategories}</h2>
                        </div>
                    </div>
                </div>

                <div class="col-sm-3">
                    <div class="panel panel-info">
                        <div class="panel-heading">Total Products</div>
                        <div class="panel-body">
                            <h2 style="margin:0;">${requestScope.totalProducts}</h2>
                        </div>
                    </div>
                </div>

                <div class="col-sm-3">
                    <div class="panel panel-warning">
                        <div class="panel-heading">Total Orders</div>
                        <div class="panel-body">
                            <h2 style="margin:0;">${requestScope.totalOrders}</h2>
                        </div>
                    </div>
                </div>

            </div>
            <h3>Online users: ${requestScope.onlineCount}</h3>

            <table class="table table-striped">
                <thead>
                    <tr>
                        <th>Number</th>
                        <th>Account</th>
                        <th>Full name</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${requestScope.onlineList}" var="u" varStatus="st">
                        <tr>
                            <td>${st.count}</td>
                            <td>${u.account}</td>
                            <td><b>${u.firstName}</b> ${u.lastName}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </body>
</html>
