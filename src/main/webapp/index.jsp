<%@page import="com.entity.User"%>
<%@page import="com.entity.BookDtls"%>
<%@page import="java.util.List"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Ebook: Index</title>
<%@include file="all_component/allCss.jsp" %>
<style type="text/css">
.back-img{
	background: url("img/book.jpeg");
	height: 50vh;
	width: 100%;
	background-repeat: no-repeat;
	background-size: cover;
}
.crd-ho:hover{
	background-color: #fcf7f7;
}
</style>
</head>
<body style="background-color: #f7f7f7;">
	<%@include file="all_component/navbar.jsp" %>
	<%
	User u=(User)session.getAttribute("userobj");
	%>
	<div class="container-fluid back-img">
		<h2 class="text-center text-white pt-5"><i class="fa-solid fa-book"></i> EBook Management System</h2>
	</div>
	
	<% Connection conn = DBConnect.getConn();
	out.println(conn);
	%>
	<!--Recent Book Start-->
	<div class="container">
		<h3 class="text-center">Recent Book</h3>
		<div class="row">
		<%
			BookDAOImpl dao2 = new BookDAOImpl(DBConnect.getConn());
			List<BookDtls> list2 = dao2.getRecentBook();
			for(BookDtls b : list2){
		%>
			<div class="col-md-3">
					<div class="card crd-ho">
						<div class="card-body text-center">
							<img alt="" src="book/<%=b.getPhotoName() %>" style="height: 200px; width: 150px">
							<p><%=b.getBookName() %></p>
							<p><%=b.getAuthor() %></p>
						<p>
							<%
							if(b.getBookCategory().equals("Old")){	
							%>
							Category:<%=b.getBookCategory() %></p>
							<div class="row">
								<a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm ml-4">View Details</a>
								<a href="" class="btn btn-danger btn-sm ml-1">500</a>	
							</div>
							<%	
							}else{
							%>
							Category:<%=b.getBookCategory() %></p>
							<div class="row">
								<%
								if(u==null){
									
								%>
								<a href="login.jsp" class="btn btn-danger btn-sm">Add Cart</a>
								<%
								}else{
								%>
								<a href="cart?bid=<%=b.getBookId() %>&&uid=<%=u.getId() %>" class="btn btn-danger btn-sm">Add Cart</a>
								<%
								}
								%>
								<a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm ml-1">View Details</a>
								<a href="" class="btn btn-danger btn-sm ml-1"><%=b.getPrice() %></a>	
							</div>
							<%
							}
							%>
						</div>
					</div>
				</div>
			<%	
			}
			%>
		</div>
		<div class="text-center">
			<a href="all_recent_books.jsp" class="btn btn-danger btn-sm mt-1">View All</a>
		</div>
	</div>
	<!--Recent Book End-->
	<hr>
	<!--New Book Start-->
	<div class="container">
		<h3 class="text-center">New Book</h3>
		<div class="row">
			<%
			BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
			List<BookDtls> list = dao.getNewBook();
			for(BookDtls b : list){
			%>
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/<%=b.getPhotoName() %>" style="height: 200px; width: 150px">
						<p><%=b.getBookName() %></p>
						<p><%=b.getAuthor() %></p>
						<p>Category: <%=b.getBookCategory() %></p>
						<div class="row">
							<%
							if(u==null){
								
							%>
							<a href="login.jsp" class="btn btn-danger btn-sm">Add Cart</a>
							<%
							}else{
							%>
							<a href="cart?bid=<%=b.getBookId() %>&&uid=<%=u.getId() %>" class="btn btn-danger btn-sm">Add Cart</a>
							<%
							}
							%>
							<a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm ml-1">View Details</a>
							<a href="" class="btn btn-danger btn-sm ml-1"><%=b.getPrice() %></a>	
						</div>
					</div>
				</div>
			</div>
			<%	
			}
			%>
		</div>
		<div class="text-center">
			<a href="all_new_books.jsp" class="btn btn-danger btn-sm mt-1">View All</a>
		</div>
	</div>
	<!--New Book End-->
	<hr>
	<!--Old Book Start-->
	<div class="container">
		<h3 class="text-center">Old Book</h3>
		<div class="row">
		<%
			BookDAOImpl dao3 = new BookDAOImpl(DBConnect.getConn());
			List<BookDtls> list3 = dao3.getOldBook();
			for(BookDtls b : list3){
		%>
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/<%=b.getPhotoName() %>" style="height: 200px; width: 150px">
						<p><%=b.getBookName() %></p>
						<p><%=b.getAuthor() %></p>
						<p>Category: <%=b.getBookCategory() %></p>
						<div class="row">
							<a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm ml-4">View Details</a>
							<a href="" class="btn btn-danger btn-sm ml-1"><%=b.getPrice() %></a>	
						</div>
					</div>
				</div>
			</div>
		<%	
		}
		%>
		</div>
		<div class="text-center">
			<a href="all_old_books.jsp" class="btn btn-danger btn-sm mt-1">View All</a>
		</div>
	</div>
	<!--Old Book End-->
	<%@include file="all_component/footer.jsp" %>
</body>
</html>