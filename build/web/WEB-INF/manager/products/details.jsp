<%-- 
    Document   : details
    Created on : Mar 16, 2026, 4:03:40 PM
    Author     : nghmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Workshop 02</title>
        <style>
            .pd-card{
                border: 1px solid #e5e5e5;
                border-radius: 10px;
                padding: 18px;
                background: #fff;
            }
            .pd-img-frame{
                width: 100%;
                height: 260px;          /* fixed frame */
                background: #f7f7f7;
                border-radius: 10px;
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
                font-weight: 700;
            }
            .pd-row{
                margin-bottom: 8px;
            }
            .pd-label{
                font-weight: 600;
                color: #555;
                width: 120px;
                display: inline-block;
            }
            .pd-actions{
                margin-top: 18px;
                display:flex;
                gap: 10px;
            }
            .pd-actions form{
                display:inline;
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
                        <div class="col-md-3 col-sm-4">
                            <div class="pd-img-frame">
                                <img src="${pageContext.request.contextPath}/${product.productImage}"
                                     alt="${product.productName}">
                            </div>
                        </div>

                        <!-- RIGHT: info -->
                        <div class="col-md-9 col-sm-8">
                            <h3 class="pd-title">${product.productName}</h3>

                            <div class="pd-row">
                                <span class="pd-label">Product ID:</span>
                                <span>${product.productId}</span>
                            </div>

                            <div class="pd-row">
                                <span class="pd-label">Price:</span>
                                <span>
                                    <fmt:formatNumber value="${product.price}" type="number"/>
                                    <span class="text-muted"> / ${product.unit}</span>
                                </span>
                            </div>

                            <div class="pd-row">
                                <span class="pd-label">Discount:</span>
                                <c:choose>
                                    <c:when test="${product.discount > 0}">
                                        <span class="label label-danger">-${product.discount}%</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-muted">No</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                                
                            <div class="pd-row">
                                <span class="pd-label">Quantity:</span>
                                <span>${product.quantity}</span>
                            </div>

                            <div class="pd-row">
                                <span class="pd-label">Status:</span>
                                <c:choose>
                                    <c:when test="${product.isActive}">
                                        <span class="label label-success">Active</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="label label-default">Inactive</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
    

                            <div class="pd-row">
                                <span class="pd-label">Posted date:</span>
                                <span>
                                    <fmt:formatDate value="${product.postedDate}" pattern="yyyy-MM-dd"/>
                                </span>
                            </div>

                            <div class="pd-row">
                                <span class="pd-label">Category: </span>
                                <span>${product.typeId.categoryName}</span>
                            </div>

                            <div class="pd-row">
                                <span class="pd-label">Account:</span>
                                <span>${product.account.account}</span>
                            </div>

                            <hr/>

                            <div class="pd-row">
                                <span class="pd-label">Brief:</span>
                                <div style="margin-top:6px;">
                                    ${product.brief}
                                </div>
                            </div>

                            <div class="pd-actions">
                                <c:url var="urlUpdate" value="/manager/products/update?productId=${requestScope.product.productId}"></c:url>
                                <a href="${urlUpdate}" class="btn btn-primary btn-sm">Update</a>

                               <form action="${pageContext.request.contextPath}/manager/products/delete" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to DELETE product ${product.productName}?');">
                                    <input type="hidden" name="productId" value="${product.productId}" />
                                    <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                                </form>

                                <a class="btn btn-default"
                                   href="${pageContext.request.contextPath}/manager/products">
                                    Back
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:if>
        </div>
    </body>
</html>
