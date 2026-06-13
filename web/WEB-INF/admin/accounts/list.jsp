<%-- 
    Document   : list
    Created on : Mar 14, 2026, 12:49:50 PM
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
            <h2>List of accounts in system</h2>

            <div class="row" style="margin-bottom: 20px; display: flex; align-items: end;">
                <div class="col-sm-2">
                    <a class="btn btn-primary" href="${pageContext.request.contextPath}/admin/accounts/create">
                        Add account
                    </a>
                </div>

                <div class="col-sm-7">
                    <form action="${pageContext.request.contextPath}/admin/accounts/search" method="get" class="form-inline">
                        <input type="text" name="keyword" class="form-control"
                               placeholder="Search by account, name, phone..."
                               value="${param.keyword}" style="width: 80%;">
                    </form>
                </div>

                <form action="${pageContext.request.contextPath}/admin/accounts/sort" method="get">
                    <select name="sort" class="form-control" onchange="this.form.submit()">
                        <option value="">Sort by...</option>
                        <option value="asc" ${param.sort == 'asc' ? 'selected' : ''}>Default (A-Z)</option>
                        <option value="desc" ${param.sort == 'desc' ? 'selected' : ''}>Reverse (Z-A)</option>
                        <option value="isUse" ${param.sort == 'isUse' ? 'selected' : ''}>Sort by active accounts</option>
                        <option value="firstName" ${param.sort == 'firstName' ? 'selected' : ''}>Sort by first name</option>
                    </select>
                </form>
            </div>
            <table class="table table-striped">
                <thead>
                    <tr class="active">
                        <th style="width: 10%">Account</th>
                        <th style="width: 20%">Fullname</th>
                        <th style="width: 12%">Birthday</th>
                        <th style="width: 8%">Gender</th>
                        <th style="width: 12%">Phone</th>
                        <th style="width: 12%">Role in system</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="i" items="${requestScope.accountList}">
                        <tr>
                            <td>${i.account}</td>
                            <td>${i.firstName}, ${i.lastName}</td>
                            <td>        
                                <fmt:formatDate value="${i.birthday}" pattern="yyyy-MM-dd" />
                            </td>
                            <td>${i.gender ? "Male" : "Female"}</td>
                            <td>${i.phone}</td>
                            <td>
                                ${i.roleInSystem == 1 ? "Administrator" : 
                                  (i.roleInSystem == 2 ? "Manager" : "Customer")}
                            </td>                            
                            <td>
                                <c:url var="urlUpdate" value="/admin/accounts/update?account=${i.account}"></c:url>
                                <a href="${urlUpdate}" class="btn btn-primary btn-sm">Update</a>

                                <form action="${pageContext.request.contextPath}/admin/accounts/update_is_use" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to ${i.isUse ? "DEACTIVE" : "ACTIVE"} account ${i.account}?');">
                                    <input type="hidden" name="account" value="${i.account}" />
                                    <input type="hidden" name="isUse" value="${i.isUse ? 'false' : 'true'}" />
                                    <button style="width: 26%" type="submit" class="btn btn-success btn-sm">
                                        ${i.isUse ? "Deactive" : "Active"}
                                    </button>
                                </form>

                                <form action="${pageContext.request.contextPath}/admin/accounts/delete" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to DELETE account ${i.account}?');">
                                    <input type="hidden" name="account" value="${i.account}" />
                                    <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </body>
</html>
