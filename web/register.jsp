<%-- 
    Document   : register
    Created on : Mar 15, 2026, 9:19:04 PM
    Author     : nghmi
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register - Workshop 02</title>

        <!-- Latest compiled and minified CSS -->
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">

        <!-- jQuery library -->
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

        <!-- Latest compiled JavaScript -->
        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>

        <style>
            body {
                height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;
                background: #f8f8f8;
            }
            .register-box{
                width: 430px;
                padding: 25px;
                border: 1px solid #ddd;
                border-radius: 10px;
                box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
                background: white;
            }
        </style>
    </head>
    <body>
        <div class="register-box">
            <h3 class="text-center">Create Customer Account</h3>
            <p class="text-success text-center">${requestScope.message}</p>

            <form action="<%=request.getContextPath()%>/register" method="POST">
                <div class="form-group">
                    <label>Account:</label>
                    <input type="text" name="acc" class="form-control"
                           value="${param.acc}" required>
                </div>

                <div class="form-group">
                    <label>Password:</label>
                    <input type="password" name="pwd" class="form-control" required>
                </div>

                <div class="form-group">
                    <label>Confirm Password:</label>
                    <input type="password" name="confirmPwd" class="form-control" required>
                </div>

                <div class="form-group">
                    <label>First Name:</label>
                    <input type="text" name="firstName" class="form-control"
                           value="${param.firstName}" required>
                </div>

                <div class="form-group">
                    <label>Last Name:</label>
                    <input type="text" name="lastName" class="form-control"
                           value="${param.lastName}" required>
                </div>
                
                <div class="form-group">
                    <label>Gender:</label>
                    <div class="gender-group">
                        <label>
                            <input type="radio" name="gender" value="true"
                                   ${param.gender == 'true' ? 'checked' : ''} required>
                            Male
                        </label>
                        <label>
                            <input type="radio" name="gender" value="false"
                                   ${param.gender == 'false' ? 'checked' : ''}>
                            Female
                        </label>
                    </div>
                </div>

                <div class="form-group">
                    <label>Phone:</label>
                    <input type="text" name="phone" class="form-control"
                           value="${param.phone}">
                </div>

                <p class="text-danger text-center">${requestScope.err}</p>

                <button type="submit" class="btn btn-success btn-block">
                    Register
                </button>

                <div class="text-center" style="margin-top: 10px;">
                    <a href="<%=request.getContextPath()%>/login.jsp">Back to Login</a>
                </div>
            </form>
        </div>
    </body>
</html>