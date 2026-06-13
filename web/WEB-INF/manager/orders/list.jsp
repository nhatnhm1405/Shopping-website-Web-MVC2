<%-- 
    Document   : list
    Created on : Mar 14, 2026, 7:14:40 PM
    Author     : nghmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Orders Management</title>
    </head>
    <body>
        <%@include file="/WEB-INF/common/navbar.jspf" %>

        <div class="container">
            <h2>Orders List</h2>

            <c:if test="${empty requestScope.orderList}">
                <div class="alert alert-info">No orders found.</div>
            </c:if>

            <c:if test="${not empty requestScope.orderList}">
                <table class="table table-bordered table-striped">
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Customer</th>
                            <th>Phone</th>
                            <th>Order Date</th>
                            <th>Total Value</th>
                            <th>Status</th>
                            <th>Account</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="o" items="${requestScope.orderList}">
                            <tr>
                                <td>${o.orderId}</td>
                                <td>${o.custName}</td>
                                <td>${o.custPhone}</td>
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
                                <td>${o.account.account}</td>
                                <td>
                                    <a class="btn btn-primary btn-sm"
                                       href="${pageContext.request.contextPath}/manager/orders/details?orderId=${o.orderId}">
                                        View Details
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
        </div>
    </body>
</html>
