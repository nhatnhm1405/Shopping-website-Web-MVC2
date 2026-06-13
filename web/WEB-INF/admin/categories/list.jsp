<%-- 
    Document   : list
    Created on : Mar 14, 2026, 4:32:47 PM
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
            <h2>List of category</h2>
            <div class="row" style="margin-bottom: 20px; display: flex; align-items: end;">
                <div class="col-sm-2">
                    <a class="btn btn-primary" href="${pageContext.request.contextPath}/admin/categories/create">
                        Add category
                    </a>
                </div>

                <div class="col-sm-7">
                    <form action="${pageContext.request.contextPath}/admin/categories/search" method="get" class="form-inline">
                        <input type="text" name="keyword" class="form-control"
                               placeholder="Search by keyword..."
                               value="${param.keyword}" style="width: 80%;">
                    </form>
                </div>

                <form action="${pageContext.request.contextPath}/admin/categories/sort" method="get">
                    <select name="sort" class="form-control" onchange="this.form.submit()">
                        <option value="">Sort by...</option>
                        <option value="typeAsc" ${param.sort == 'typeAsc' ? 'selected' : ''}>Type ID ↑</option>
                        <option value="typeDesc" ${param.sort == 'typeDesc' ? 'selected' : ''}>Type ID ↓</option>
                        <option value="nameAsc" ${param.sort == 'nameAsc' ? 'selected' : ''}>Name A-Z</option>
                        <option value="nameDesc" ${param.sort == 'nameDesc' ? 'selected' : ''}>Name Z-A</option>
                    </select>
                </form>
            </div>
            <table class="table table-striped">
                <thead>
                    <tr class="active">
                        <th style="width: 15%">Type ID</th>
                        <th style="width: 30%">Category Name</th>
                        <th style="width: 35%">Memo</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="i" items="${requestScope.categoryList}">
                        <tr>
                            <td>${i.typeId}</td>
                            <td>${i.categoryName}</td>
                            <td>${i.memo}</td>
                            <td>
                                <c:url var="urlUpdate" value="/admin/categories/update?typeId=${i.typeId}"></c:url>
                                <a href="${urlUpdate}" class="btn btn-primary btn-sm">Update</a>

                                <form action="${pageContext.request.contextPath}/admin/categories/delete" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to DELETE category ${i.categoryName}?');">
                                    <input type="hidden" name="typeId" value="${i.typeId}" />
                                    <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
        </div>
    </body>
</html>
