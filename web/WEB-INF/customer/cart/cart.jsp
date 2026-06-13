<%-- 
    Document   : cart
    Created on : Mar 14, 2026, 4:29:34 PM
    Author     : nghmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.Map"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Workshop 02</title>
        <style>
            .cart-title {
                margin: 20px 0;
                font-weight: 700;
            }

            .cart-box {
                background: #fff;
                border: 1px solid #e5e5e5;
                border-radius: 10px;
                padding: 18px;
                margin-bottom: 20px;
            }

            .cart-table th,
            .cart-table td {
                vertical-align: middle !important;
            }

            .cart-img {
                width: 70px;
                height: 70px;
                object-fit: cover;
                border-radius: 8px;
                border: 1px solid #eee;
            }

            .cart-summary {
                text-align: right;
                margin-top: 15px;
            }

            .cart-total {
                font-size: 22px;
                font-weight: 700;
                color: #d9534f;
            }

            .cart-actions {
                margin-top: 20px;
                display: flex;
                gap: 10px;
                justify-content: flex-end;
                flex-wrap: wrap;
            }

            .checkout-title {
                margin-top: 25px;
                margin-bottom: 15px;
                font-weight: 700;
            }
        </style>
    </head>
    <body>
        <%@include file="/WEB-INF/common/navbar.jspf" %>

        <div class="container">
            <h2 class="cart-title">My Cart</h2>

            <c:if test="${not empty sessionScope.msg}">
                <div class="alert alert-info">${sessionScope.msg}</div>
                <c:remove var="msg" scope="session"/>
            </c:if>

            <c:choose>
                <c:when test="${empty sessionScope.cart}">
                    <div class="cart-box">
                        <div class="alert alert-warning" style="margin-bottom:0;">
                            Your cart is empty.
                        </div>

                        <div style="margin-top:15px;">
                            <a href="${pageContext.request.contextPath}/productportfolio" class="btn btn-primary">
                                Continue Shopping
                            </a>
                        </div>
                    </div>
                </c:when>

                <c:otherwise>
                    <div class="cart-box">
                        <table class="table table-bordered cart-table">
                            <thead>
                                <tr>
                                    <th style="width: 90px;">Image</th>
                                    <th>Product</th>
                                    <th style="width: 160px;">Price</th>
                                    <th style="width: 120px;">Quantity</th>
                                    <th style="width: 160px;">Subtotal</th>
                                    <th style="width: 110px;">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:set var="total" value="0"/>

                                <c:forEach var="entry" items="${sessionScope.cart}">
                                    <c:set var="item" value="${entry.value}"/>
                                    <tr>
                                        <td>
                                            <img class="cart-img"
                                                 src="${pageContext.request.contextPath}${item.product.productImage}"
                                                 alt="${item.product.productName}">
                                        </td>
                                        <td>
                                            <strong>${item.product.productName}</strong>
                                            <br>
                                            <small class="text-muted">${item.product.productId}</small>
                                        </td>
                                        <td>
                                            <fmt:formatNumber value="${item.finalPrice}" type="number"/> VND
                                        </td>
                                        <td>
                                            ${item.quantity}
                                        </td>
                                        <td>
                                            <fmt:formatNumber value="${item.subtotal}" type="number"/> VND
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/customer/cart/remove?productId=${item.product.productId}"
                                               class="btn btn-danger btn-sm"
                                               onclick="return confirm('Remove this item?');">
                                                Remove
                                            </a>
                                        </td>
                                    </tr>

                                    <c:set var="total" value="${total + item.subtotal}"/>
                                </c:forEach>
                            </tbody>
                        </table>

                        <div class="cart-summary">
                            <div>Total Amount</div>
                            <div class="cart-total">
                                <fmt:formatNumber value="${total}" type="number"/> VND
                            </div>
                        </div>

                        <div class="cart-actions">
                            <a href="${pageContext.request.contextPath}/productportfolio" class="btn btn-default">
                                Continue Shopping
                            </a>
                        </div>

                        <hr/>

                        <h4 class="checkout-title">Checkout Information</h4>

                        <form action="${pageContext.request.contextPath}/customer/checkout" method="post">
                            <div class="row">
                                <div class="col-sm-4">
                                    <div class="form-group">
                                        <label>Customer Name</label>
                                        <input type="text" name="custName" class="form-control" required>
                                    </div>
                                </div>

                                <div class="col-sm-4">
                                    <div class="form-group">
                                        <label>Phone</label>
                                        <input type="text" name="custPhone" class="form-control" required>
                                    </div>
                                </div>

                                <div class="col-sm-4">
                                    <div class="form-group">
                                        <label>Address</label>
                                        <input type="text" name="custAddr" class="form-control" required>
                                    </div>
                                </div>
                            </div>

                            <div class="cart-actions">
                                <button type="submit" class="btn btn-success">
                                    Checkout
                                </button>
                            </div>
                        </form>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </body>
</html>