<%-- 
    Document   : login
    Created on : Mar 14, 2026, 1:30:52 AM
    Author     : nghmi
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Workshop 02</title>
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
            }
            .login-box{
                width: 400px;
                padding: 25px;
                border: 1px solid #ddd;
                border-radius: 10px;
                box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
            }
        </style>
    </head>
    <body>
        <div class="login-box">
            <h3 class="text-center">Login to Product Intro App</h3>
            
            <p class="text-success text-center">
                ${param.message}
            </p>

            <form action="<%=request.getContextPath()%>/login" method="POST">
                <div class="form-group">
                    <label>Account:</label>
                    <input type="text" name="acc" class="form-control">
                </div>
                <div class="form-group">
                    <label>Password:</label>
                    <input type="password" name="pwd" class="form-control">
                </div>
                
                <p style="color: red" class="text-center">${requestScope.err}</p>
                
                <button type="submit" class="btn btn-primary btn-block">
                    Login
                </button>
            </form>

            <div class="text-center" style="margin-top: 12px;">
                Don't have an account?
                <a href="<%=request.getContextPath()%>/register">Register</a>
            </div>
        </div>
    </body>
</html>