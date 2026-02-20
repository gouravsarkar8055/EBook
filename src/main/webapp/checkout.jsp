<%@page import="com.entity.Cart"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.CartDAOImpl"%>
<%@page import="com.entity.User"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Ebook: View_Book_Details</title>
<%@include file="all_component/allCss.jsp" %>
</head>
<body style="background-color: #f7f7f7;">
	<%@include file="all_component/navbar.jsp" %>
	<c:if test="${empty userobj }">
		<c:redirect url="login.jsp" />
	</c:if>

	<c:if test="${not empty succMsg }">
		<div class="alert alert-success text-center" role="alert">
			${succMsg }
		</div>
		<c:remove var="succMsg" scope="session"/>
	</c:if>
	<c:if test="${not empty failedMsg }">
		<div class="alert alert-danger text-center" role="alert">
			${failedMsg }
		</div>
		<c:remove var="failedMsg" scope="session"/>
	</c:if>
	<div class="container p-3">
		<div class="row">
			<div class="col-md-6">
				
				<div class="card">
					<div class="card-body bg-white">
					<h3 class="text-center text-success">Your Selected Item</h3>
						<table class="table table-striped">
							<thead>
								<tr>
									<th scope="col">BookName</th>
									<th scope="col">Author</th>
									<th scope="col">Price</th>
									<th scope="col">Action</th>
								</tr>
							</thead>
							<tbody>
							<%
							User u=(User)session.getAttribute("userobj");
							CartDAOImpl dao = new CartDAOImpl(DBConnect.getConn());
							List<Cart> cart=dao.getBookByUser(u.getId());
							int totPrice=0;
							for(Cart c:cart){
								totPrice=c.getTotalPrice();
							%>
								<tr>
									<th scope="row"><%=c.getBookName() %></th>
									<td><%=c.getAuthor() %></td>
									<td><%=c.getPrice() %></td>
									<td><a href="remove_book?cid=<%=c.getCid() %>" class="btn btn-danger btn-sm">Remove</a></td>
								</tr>
							<%
							}
							%>
								<tr>
									<th>Total Price</th>
									<td></td>
									<td></td>
									<th><%=totPrice %></th>
								</tr>
							</tbody>
						</table>
					</div>
				</div>
			</div>
			<div class="col-md-6">
				<div class="card">
					<div class="card-body bg-white">
						<h3 class="text-center text-success">Your Details for Order</h3>
						<form action="order" method="post">
						<input type="hidden" value="${userobj.id }" name="id">
							<div class="form-row">
								<div class="form-group col-md-6">
									<label for="inputEmail4">Name</label> <input type="text"
										class="form-control" id="inputEmail4" name="name" value="<%=u.getName()%>" required="required">
								</div>
								<div class="form-group col-md-6">
									<label for="inputPassword4">Email</label> <input
										type="email" class="form-control" id="inputPassword4" name="email" value="<%=u.getEmail()%>" required="required">
								</div>
							</div>
							
							<div class="form-row">
								<div class="form-group col-md-6">
									<label for="inputEmail4">Mobile No</label> <input type="number"
										class="form-control" id="inputEmail4" name="phno" value="<%=u.getPhno()%>" required="required">
								</div>
								<div class="form-group col-md-6">
									<label for="inputPassword4">Address</label> <input
										type="text" class="form-control" id="inputPassword4" name="address" required="required">
								</div>
							</div>

							<div class="form-row">
								<div class="form-group col-md-6">
									<label for="inputEmail4">Landmark</label> <input type="text"
										class="form-control" id="inputEmail4" name="landmark" required="required">
								</div>
								<div class="form-group col-md-6">
									<label for="inputPassword4">City</label> <input
										type="text" class="form-control" id="inputPassword4" name="city" required="required">
								</div>
							</div>

							<div class="form-row">
								<div class="form-group col-md-6">
									<label for="inputEmail4">State</label> <input type="text"
										class="form-control" id="inputEmail4" name="state" required="required">
								</div>
								<div class="form-group col-md-6">
									<label for="inputPassword4">Zip</label> <input
										type="text" class="form-control" id="inputPassword4" name="zip" required="required">
								</div>
							</div>
							
							<div class="form-group">
								<label for="exampleInputPassword1">Payment Type</label> 
								<select id="inputState" name="ptype" class="form-control">
									<option value="noselect">--select--</option>
									<option value="COD">Cash on Delivery</option>
								</select>
							</div>
							
							<div class="text-center">
								<button class="btn btn-warning">Order Now</button>
								<a href="index.jsp" class="btn btn-success">Continue Shopping</a>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>