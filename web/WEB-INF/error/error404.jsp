<%-- 
    Document   : error404
    Created on : Mar 15, 2026, 10:12:24 PM
    Author     : nghmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Workshop 02</title>
        <style>
            body {
                background-color: #ffffff;
                height: 100vh;
            }

            .error-container {
                text-align: center;
                margin-top: 120px;
            }

            .error-code {
                font-size: 150px;
                font-weight: bold;
                color: #2a5298;
                letter-spacing: 10px;
                text-shadow: 4px 4px 20px rgba(0,0,0,0.4);
            }

            .error-message {
                font-size: 20px;
                color: #555;
                margin-bottom: 40px;
            }

            .other-pages h4 {
                margin-bottom: 25px;
                color: #333;
            }

            .other-pages a {
                display: inline-block;
                margin: 0 15px;
                padding: 12px 28px;
                border-radius: 25px;
                border: 2px solid #2a5298;
                color: #2a5298;
                font-weight: bold;
                text-decoration: none;
                transition: 0.3s;
            }

            .other-pages a:hover {
                background-color: #2a5298;
                color: white;
            }
        </style>
    </head>
    <body>
        <%@include file="/WEB-INF/common/navbar.jspf" %>
        <div class="container error-container">
            <div class="error-code">
                404
            </div>
            <div class="error-message">
                We are sorry due to unavailable page URL :(
            </div>
            <div class="other-pages">
                <h4>You can view another page:</h4>

                <c:if test="${sessionScope.info.roleInSystem == 1}">
                    <a href="${pageContext.request.contextPath}/admin/accounts">Accounts</a>
                    <a href="${pageContext.request.contextPath}/admin/categories">Categories</a>
                    <a href="${pageContext.request.contextPath}/manager/products">Product Portfolio</a>
                </c:if>

                <c:if test="${sessionScope.info.roleInSystem == 2}">
                    <a href="${pageContext.request.contextPath}/manager/products">Product Portfolio</a>
                    <a href="${pageContext.request.contextPath}/manager/orders">Orders Information</a>
                    <a href="${pageContext.request.contextPath}/manager/dashboard">Dashboard</a>
                </c:if>

                <c:if test="${sessionScope.info.roleInSystem == 3}">
                    <a href="${pageContext.request.contextPath}/customer/productportfolio">Product Portfolio</a>
                    <a href="${pageContext.request.contextPath}/customer/cart">Cart Shop</a>
                    <a href="${pageContext.request.contextPath}/customer/orders">Orders</a>
                </c:if>
            </div>
        </div>
    </body>
</html>
