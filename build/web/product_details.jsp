<%-- 
    Document   : product_details
    Created on : Mar 16, 2026, 6:58:56 PM
    Author     : nghmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Workshop 02</title>
        <style>
            .pd-card{
                border: 1px solid #e5e5e5;
                border-radius: 12px;
                padding: 20px;
                background: #fff;
                box-shadow: 0 4px 14px rgba(0,0,0,0.05);
            }

            .pd-img-frame{
                width: 100%;
                height: 320px;
                background: #f7f7f7;
                border-radius: 12px;
                overflow: hidden;
                display:flex;
                align-items:center;
                justify-content:center;
            }

            .pd-img-frame img{
                width:100%;
                height:100%;
                object-fit: cover;
                display:block;
            }

            .pd-title{
                margin-top: 0;
                margin-bottom: 16px;
                font-weight: 700;
            }

            .pd-row{
                margin-bottom: 10px;
            }

            .pd-label{
                font-weight: 600;
                color: #555;
                width: 120px;
                display: inline-block;
                vertical-align: top;
            }

            .pd-price-box{
                margin: 14px 0 16px;
                padding: 14px 16px;
                background: #fafafa;
                border: 1px solid #eee;
                border-radius: 10px;
            }

            .pd-price-current{
                font-size: 28px;
                font-weight: 700;
                color: #d9534f;
                margin-right: 10px;
            }

            .pd-price-old{
                font-size: 16px;
                color: #999;
                text-decoration: line-through;
                margin-right: 10px;
            }

            .pd-badge{
                display: inline-block;
                padding: 4px 10px;
                border-radius: 999px;
                background: #d9534f;
                color: #fff;
                font-size: 12px;
                font-weight: 600;
            }

            .pd-status{
                margin-left: 6px;
            }

            .pd-brief{
                margin-top: 6px;
                line-height: 1.6;
            }

            .pd-buy-box{
                margin-top: 20px;
                padding-top: 16px;
                border-top: 1px solid #eee;
            }

            .pd-qty{
                margin-bottom: 14px;
            }

            .pd-qty input{
                width: 90px;
                display: inline-block;
                margin-left: 8px;
            }

            .pd-actions{
                margin-top: 10px;
                display:flex;
                gap: 10px;
                flex-wrap: wrap;
            }

            .pd-actions form{
                display:inline-block;
                margin: 0;
            }

            .pd-actions .btn{
                min-width: 120px;
                border-radius: 8px;
                font-weight: 600;
            }

            @media (max-width: 767px){
                .pd-img-frame{
                    height: 240px;
                    margin-bottom: 18px;
                }

                .pd-label{
                    width: 100px;
                }
            }
        </style>
    </head>
    <body>
        <%@include file="/WEB-INF/common/navbar.jspf" %>
        <div class="container">
            <h2>Product Details</h2>

            <c:if test="${empty product}">
                <div class="alert alert-warning">Product not found.</div>
            </c:if>

            <c:if test="${not empty product}">
                <div class="pd-card">
                    <div class="row">
                        <!-- LEFT: image -->
                        <div class="col-md-4 col-sm-5">
                            <div class="pd-img-frame">
                                <img src="${pageContext.request.contextPath}${product.productImage}"
                                     alt="${product.productName}">
                            </div>
                        </div>

                        <!-- RIGHT: info -->
                        <div class="col-md-8 col-sm-7">
                            <h3 class="pd-title">${product.productName}</h3>

                            <div class="pd-row">
                                <span class="pd-label">Product ID:</span>
                                <span>${product.productId}</span>
                            </div>

                            <div class="pd-row">
                                <span class="pd-label">Category:</span>
                                <span>${product.typeId.categoryName}</span>
                            </div>

                            <div class="pd-row">
                                <span class="pd-label">Posted date:</span>
                                <span>
                                    <fmt:formatDate value="${product.postedDate}" pattern="yyyy-MM-dd"/>
                                </span>
                            </div>

                            <div class="pd-row">
                                <span class="pd-label">Status:</span>
                                <c:choose>
                                    <c:when test="${product.isActive}">
                                        <span class="label label-success pd-status">Active</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="label label-default pd-status">Inactive</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="pd-row">
                                <span class="pd-label">Quantity:</span>
                                <c:choose>
                                    <c:when test="${product.quantity > 0}">
                                        <span>${product.quantity} available</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-danger">Out of stock</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="pd-price-box">
                                <c:set var="finalPrice" value="${product.price - (product.price * product.discount / 100)}" />

                                <c:choose>
                                    <c:when test="${product.discount > 0}">
                                        <span class="pd-price-current">
                                            <fmt:formatNumber value="${finalPrice}" type="number"/>
                                        </span>
                                        <span class="pd-price-old">
                                            <fmt:formatNumber value="${product.price}" type="number"/>
                                        </span>
                                        <span class="pd-badge">-${product.discount}%</span>
                                        <div class="text-muted" style="margin-top:6px;">
                                            VND / ${product.unit}
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="pd-price-current" style="color:#333;">
                                            <fmt:formatNumber value="${product.price}" type="number"/>
                                        </span>
                                        <div class="text-muted" style="margin-top:6px;">
                                            VND / ${product.unit}
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="pd-row">
                                <span class="pd-label">Brief:</span>
                                <div class="pd-brief">
                                    ${product.brief}
                                </div>
                            </div>

                            <div class="pd-buy-box">
                                <c:choose>
                                    <c:when test="${product.isActive and product.quantity > 0}">
                                        <form action="${pageContext.request.contextPath}/customer/cart/add" method="post">
                                            <input type="hidden" name="productId" value="${product.productId}">

                                            <div class="pd-qty">
                                                <label for="qty"><strong>Quantity:</strong></label>
                                                <input id="qty"
                                                       type="number"
                                                       name="qty"
                                                       value="1"
                                                       min="1"
                                                       max="${product.quantity}"
                                                       class="form-control">
                                            </div>

                                            <div class="pd-actions">
                                                <a class="btn btn-default"
                                                   href="${pageContext.request.contextPath}/product_portfolio.jsp">
                                                    Back
                                                </a>

                                                <button type="submit" class="btn btn-primary">
                                                    Add to Cart
                                                </button>
                                            </div>
                                        </form>

                                        <form action="${pageContext.request.contextPath}/customer/cart/add" method="post" style="margin-top:10px;">
                                            <input type="hidden" name="productId" value="${product.productId}">
                                            <input type="hidden" name="qty" value="1">
                                            <input type="hidden" name="buyNow" value="true">

                                            <div class="pd-actions">
                                                <button type="submit" class="btn btn-success">
                                                    Buy Now
                                                </button>
                                            </div>
                                        </form>
                                    </c:when>

                                    <c:when test="${product.quantity == 0}">
                                        <div class="pd-actions">
                                            <a class="btn btn-default"
                                               href="${pageContext.request.contextPath}/product_portfolio.jsp">
                                                Back
                                            </a>
                                            <button class="btn btn-default" disabled>
                                                Out of stock
                                            </button>
                                        </div>
                                    </c:when>

                                    <c:otherwise>
                                        <div class="pd-actions">
                                            <a class="btn btn-default"
                                               href="${pageContext.request.contextPath}/product_portfolio.jsp">
                                                Back
                                            </a>
                                            <button class="btn btn-default" disabled>
                                                Unavailable
                                            </button>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>
            </c:if>
        </div>
    </body>
</html>