<%-- 
    Document   : product_portfolio
    Created on : Mar 16, 2026, 6:58:39 PM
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
            .p-page-title {
                margin: 20px 0 15px;
                font-weight: 700;
            }

            /* toolbar */
            .p-toolbar {
                margin: 18px 0 25px;
                padding: 16px;
                background: #f8f9fb;
                border: 1px solid #e6e6e6;
                border-radius: 10px;
            }

            .p-toolbar .form-control {
                height: 40px;
                border-radius: 6px;
                box-shadow: none;
                border: 1px solid #d9d9d9;
            }

            .p-toolbar .form-control:focus {
                border-color: #337ab7;
                box-shadow: none;
            }

            .p-toolbar .btn {
                height: 40px;
                border-radius: 6px;
                padding: 0 16px;
                font-weight: 600;
            }

            .p-search-form .input-group .form-control {
                border-top-right-radius: 0;
                border-bottom-right-radius: 0;
            }

            .p-search-form .input-group-btn .btn {
                border-top-left-radius: 0;
                border-bottom-left-radius: 0;
            }

            /* card */
            .p-card {
                border: 1px solid #e5e5e5;
                border-radius: 10px;
                overflow: hidden;
                margin-bottom: 25px;
                background: #fff;
                transition: transform .12s ease, box-shadow .12s ease;
            }

            .p-card:hover {
                transform: translateY(-3px);
                box-shadow: 0 6px 18px rgba(0,0,0,0.08);
            }

            .p-img-link {
                display: block;
                text-decoration: none;
                color: inherit;
            }

            .p-img-frame {
                width: 100%;
                height: 200px;
                background: #f7f7f7;
                display: flex;
                align-items: center;
                justify-content: center;
                overflow: hidden;
            }

            .p-img-frame img {
                width: 100%;
                height: 100%;
                object-fit: cover;
                display: block;
            }

            .p-body {
                padding: 12px 12px 14px;
            }

            .p-name {
                font-size: 16px;
                font-weight: 600;
                margin: 0 0 8px;
                line-height: 1.35;
                height: 42px;
                overflow: hidden;
            }

            .p-price {
                font-size: 15px;
                margin: 0 0 8px;
            }

            .p-discount {
                margin-bottom: 10px;
                min-height: 22px;
            }

            .p-badge {
                display: inline-block;
                padding: 3px 8px;
                border-radius: 999px;
                background: #d9534f;
                color: #fff;
                font-size: 12px;
            }

            .p-actions {
                margin-top: 10px;
            }

            .p-actions .btn {
                border-radius: 6px;
                font-size: 13px;
                font-weight: 600;
            }

            .p-clear {
                clear: both;
            }

            @media (max-width: 767px) {
                .p-toolbar > div {
                    margin-bottom: 10px;
                }

                .p-toolbar > div:last-child {
                    margin-bottom: 0;
                }

                .p-actions .btn {
                    margin-bottom: 6px;
                }
            }
        </style>
    </head>
    <body>
        <%@include file="/WEB-INF/common/navbar.jspf" %>

        <div class="container">
            <h2 class="p-page-title">Product Portfolio</h2>

            <div class="row p-toolbar">
                <div class="col-sm-6">
                    <form action="${pageContext.request.contextPath}/productportfolio/search" method="get" class="form-inline p-search-form">
                        <div class="input-group" style="width: 100%;">
                            <input type="text" name="keyword" class="form-control"
                                   placeholder="Search by keyword..."
                                   value="${param.keyword}">
                            <span class="input-group-btn">
                                <button type="submit" class="btn btn-primary">Search</button>
                            </span>
                        </div>
                    </form>
                </div>

                <div class="col-sm-3">
                    <form action="${pageContext.request.contextPath}/productportfolio/filter" method="get">
                        <select name="filter" class="form-control" onchange="this.form.submit()">
                            <option value="">Filter by...</option>
                            <option value="isDiscount" ${param.filter == 'isDiscount' ? 'selected' : ''}>Is Discount</option>
                            <option value="lowIncome" ${param.filter == 'lowIncome' ? 'selected' : ''}>Less than 5.000.000 VND</option>
                            <option value="mediumIncome" ${param.filter == 'mediumIncome' ? 'selected' : ''}>5.000.000 - 15.000.000 VND</option>
                            <option value="highIncome" ${param.filter == 'highIncome' ? 'selected' : ''}>More than 15.000.000 VND</option>
                        </select>
                    </form>
                </div>

                <div class="col-sm-3">
                    <form action="${pageContext.request.contextPath}/productportfolio/sort" method="get">
                        <select name="sort" class="form-control" onchange="this.form.submit()">
                            <option value="">Sort by...</option>
                            <option value="priceAsc" ${param.sort == 'priceAsc' ? 'selected' : ''}>Price ↑</option>
                            <option value="priceDesc" ${param.sort == 'priceDesc' ? 'selected' : ''}>Price ↓</option>
                            <option value="nameAsc" ${param.sort == 'nameAsc' ? 'selected' : ''}>Name A-Z</option>
                            <option value="nameDesc" ${param.sort == 'nameDesc' ? 'selected' : ''}>Name Z-A</option>
                        </select>
                    </form>
                </div>
            </div>

            <c:if test="${empty requestScope.productList}">
                <div class="alert alert-info">No products found.</div>
            </c:if>

            <div class="row">
                <c:forEach var="p" items="${requestScope.productList}" varStatus="st">
                    <div class="col-sm-3 col-xs-6">
                        <div class="p-card">
                            <a class="p-img-link"
                               href="${pageContext.request.contextPath}/customer/details?productId=${p.productId}">
                                <div class="p-img-frame">
                                    <img src="${pageContext.request.contextPath}${p.productImage}"
                                         alt="${p.productName}">
                                </div>
                            </a>

                            <div class="p-body">
                                <p class="p-name">${p.productName}</p>

                                <p class="p-price">
                                    <strong>
                                        <fmt:formatNumber value="${p.price}" type="number"/>
                                    </strong>
                                    <span class="text-muted"> VND / ${p.unit}</span>
                                </p>

                                <div class="p-discount">
                                    <c:if test="${p.discount > 0}">
                                        <span class="p-badge">-${p.discount}%</span>
                                    </c:if>
                                </div>

                                <div class="p-actions">
                                    <a href="${pageContext.request.contextPath}/customer/details?productId=${p.productId}"
                                       class="btn btn-default btn-sm">
                                        View Details
                                    </a>

                                    <a href="${pageContext.request.contextPath}/customer/cart/add?productId=${p.productId}"
                                       class="btn btn-success btn-sm">
                                        Buy Now
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <c:if test="${(st.index + 1) % 4 == 0}">
                        <div class="p-clear visible-sm-block visible-md-block visible-lg-block"></div>
                    </c:if>

                    <c:if test="${(st.index + 1) % 2 == 0}">
                        <div class="p-clear visible-xs-block"></div>
                    </c:if>
                </c:forEach>
            </div>
        </div>
    </body>
</html>