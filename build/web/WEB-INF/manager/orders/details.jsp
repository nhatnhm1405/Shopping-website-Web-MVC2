<%-- 
    Document   : details
    Created on : Mar 14, 2026, 7:18:18 PM
    Author     : nghmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Workshop 02</title>
        <style>
            .box {
                border: 1px solid #e5e5e5;
                border-radius: 10px;
                padding: 18px;
                background: #fff;
                margin-bottom: 20px;
            }
            .row-info {
                margin-bottom: 10px;
            }
            .label-title {
                display: inline-block;
                width: 140px;
                font-weight: 600;
                color: #555;
            }
        </style>
    </head>
    <body>
        <%@include file="/WEB-INF/common/navbar.jspf" %>

        <div class="container">
            <h2>Order Details</h2>

            <c:if test="${empty requestScope.order}">
                <div class="alert alert-warning">Order not found.</div>
            </c:if>

            <c:if test="${not empty requestScope.order}">
                <div class="box">
                    <div class="row-info">
                        <span class="label-title">Order ID:</span>
                        <span>${order.orderId}</span>
                    </div>

                    <div class="row-info">
                        <span class="label-title">Customer Name:</span>
                        <span>${order.custName}</span>
                    </div>

                    <div class="row-info">
                        <span class="label-title">Address:</span>
                        <span>${order.custAddr}</span>
                    </div>

                    <div class="row-info">
                        <span class="label-title">Phone:</span>
                        <span>${order.custPhone}</span>
                    </div>

                    <div class="row-info">
                        <span class="label-title">Order Date:</span>
                        <span>
                            <fmt:formatDate value="${order.orderDate}" pattern="yyyy-MM-dd HH:mm"/>
                        </span>
                    </div>

                    <div class="row-info">
                        <span class="label-title">Delivered Date:</span>
                        <span>
                            <c:choose>
                                <c:when test="${not empty order.deliveredDate}">
                                    <fmt:formatDate value="${order.deliveredDate}" pattern="yyyy-MM-dd HH:mm"/>
                                </c:when>
                                <c:otherwise>
                                    <span class="text-muted">Not delivered yet</span>
                                </c:otherwise>
                            </c:choose>
                        </span>
                    </div>

                    <div class="row-info">
                        <span class="label-title">Total Value:</span>
                        <span>
                            <fmt:formatNumber value="${order.totalValue}" type="number"/> VND
                        </span>
                    </div>

                    <div class="row-info">
                        <span class="label-title">Status:</span>
                        <span class="label ${order.ordStateLabelClass}">
                            ${order.ordStateText}
                        </span>
                    </div>

                    <div class="row-info">
                        <span class="label-title">Account:</span>
                        <span>${order.account.account}</span>
                    </div>
                </div>

                <div class="box">
                    <h4>Order Item List</h4>

                    <c:if test="${empty order.orderDetailsCollection}">
                        <div class="alert alert-info">No order details found.</div>
                    </c:if>

                    <c:if test="${not empty order.orderDetailsCollection}">
                        <table class="table table-bordered table-striped">
                            <thead>
                                <tr>
                                    <th>Detail ID</th>
                                    <th>Product ID</th>
                                    <th>Product Name</th>
                                    <th>Quantity</th>
                                    <th>Price</th>
                                    <th>Discount</th>
                                    <th>Subtotal</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="d" items="${order.orderDetailsCollection}">
                                    <tr>
                                        <td>${d.detailId}</td>
                                        <td>${d.productId.productId}</td>
                                        <td>${d.productId.productName}</td>
                                        <td>${d.quantity}</td>
                                        <td><fmt:formatNumber value="${d.price}" type="number"/> VND</td>
                                        <td>${d.discount}%</td>
                                        <td>
                                            <fmt:formatNumber value="${d.quantity * (d.price - (d.price * d.discount / 100.0))}" type="number"/>
                                            VND
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:if>
                </div>

                <div class="box">
                    <form action="${pageContext.request.contextPath}/manager/orders/update-status" method="post" class="form-inline">
                        <input type="hidden" name="orderId" value="${order.orderId}">

                        <div class="form-group">
                            <label for="status">Update Status:</label>
                            <select name="status" id="status" class="form-control">
                                <option value="0" ${order.ordState == 0 ? 'selected' : ''}>New</option>
                                <option value="1" ${order.ordState == 1 ? 'selected' : ''}>Approved</option>
                                <option value="2" ${order.ordState == 2 ? 'selected' : ''}>Pending</option>
                                <option value="3" ${order.ordState == 3 ? 'selected' : ''}>Delivery</option>
                                <option value="-1" ${order.ordState == -1 ? 'selected' : ''}>Rejected</option>
                            </select>
                        </div>

                        <button type="submit" class="btn btn-primary">
                            Update Status
                        </button>

                        <a class="btn btn-default"
                           href="${pageContext.request.contextPath}/manager/orders">
                            Back
                        </a>
                    </form>
                </div>
            </c:if>
        </div>
    </body>
</html>
