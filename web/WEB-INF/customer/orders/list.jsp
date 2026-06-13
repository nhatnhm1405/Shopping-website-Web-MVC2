<%-- 
    Document   : list
    Created on : Mar 14, 2026, 9:18:42 PM
    Author     : nghmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Workshop 02</title>
        <style>
            .o-title {
                margin: 20px 0;
                font-weight: 700;
            }
            .o-box {
                background: #fff;
                border: 1px solid #e5e5e5;
                border-radius: 10px;
                padding: 18px;
            }
        </style>
    </head>
    <body>
        <%@include file="/WEB-INF/common/navbar.jspf" %>

        <div class="container">
            <h2 class="o-title">My Orders</h2>

            <div class="o-box">
                <c:if test="${empty requestScope.orderList}">
                    <div class="alert alert-info" style="margin-bottom:0;">
                        You have no orders yet.
                    </div>
                </c:if>

                <c:if test="${not empty requestScope.orderList}">
                    <table class="table table-bordered table-striped">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Order Date</th>
                                <th>Total Value</th>
                                <th>Status</th>
                                <th style="width:140px;">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="o" items="${requestScope.orderList}">
                                <tr>
                                    <td>${o.orderId}</td>
                                    <td>
                                        <fmt:formatDate value="${o.orderDate}" pattern="yyyy-MM-dd HH:mm"/>
                                    </td>
                                    <td>
                                        <fmt:formatNumber value="${o.totalValue}" type="number"/> VND
                                    </td>
                                    <td>
                                        <span class="label ${o.ordStateLabelClass}">
                                            ${o.ordStateText}
                                        </span>
                                    </td>
                                    <td>
                                        <a class="btn btn-primary btn-sm"
                                           href="${pageContext.request.contextPath}/customer/orders/details?orderId=${o.orderId}">
                                            View Details
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>
            </div>
        </div>
    </body>
</html>
