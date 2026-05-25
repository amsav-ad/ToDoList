<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="to_do_list.entity.Tasks"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>All Tasks | To-Do App</title>

<!-- Bootstrap -->

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

*{
	margin:0;
	padding:0;
	box-sizing:border-box;
	font-family:Arial;
}

body{
	background:#f5f3ff;
	min-height:100vh;
}

.container{
	margin-top:50px;
	margin-bottom:50px;
}

.card{
	padding:25px;
	border-radius:20px;
	border:none;
}

h2{
	color:#5b21b6;
	font-weight:700;
}

table{
	text-align:center;
	vertical-align:middle;
}

thead{
	background:#7c3aed;
	color:white;
}

.update-btn{
	background:#7c3aed;
	color:white;
	padding:6px 14px;
	border-radius:10px;
	text-decoration:none;
	border:none;
	transition:0.3s;
}

.delete-btn{
	background:#dc3545;
	color:white;
	padding:6px 14px;
	border-radius:10px;
	text-decoration:none;
	border:none;
	transition:0.3s;
}

.update-btn:hover{
	background:#5b21b6;
}

.delete-btn:hover{
	background:#bb2d3b;
}

.modal-header{
	background:#7c3aed;
	color:white;
}

.save-btn{
	background:#7c3aed;
	color:white;
	border:none;
}

.save-btn:hover{
	background:#5b21b6;
}

.back-btn{
	border-radius:12px;
	font-weight:500;
	padding:10px 25px;
}

.no-task{
	font-size:18px;
	font-weight:500;
	color:#777;
}

</style>

</head>

<body>

	<div class="container">

		<div class="card shadow">

			<h2 class="text-center mb-4">
				All Tasks
			</h2>

			<table class="table table-bordered table-hover">

				<thead>

					<tr>

						<th>Task ID</th>
						<th>Task Name</th>
						<th>Duration</th>
						<th>Update</th>
						<th>Delete</th>

					</tr>

				</thead>

				<tbody>

					<%

					List<Tasks> tasks =
					(List<Tasks>)request.getAttribute("tasks");

					if(tasks != null && !tasks.isEmpty()){

						for(Tasks task : tasks){

					%>

					<tr>

						<td><%= task.getId() %></td>

						<td><%= task.getName() %></td>

						<td><%= task.getDuration() %></td>

						<td>

							<button
								type="button"
								class="update-btn"
								data-bs-toggle="modal"
								data-bs-target="#updateModal<%= task.getId() %>">

								Update

							</button>

						</td>

						<td>

							<button
								type="button"
								class="delete-btn"
								data-bs-toggle="modal"
								data-bs-target="#deleteModal<%= task.getId() %>">

								Delete

							</button>

						</td>

					</tr>



					<!-- Update Modal -->

					<div class="modal fade"
						id="updateModal<%= task.getId() %>"
						tabindex="-1">

						<div class="modal-dialog">

							<div class="modal-content">

								<div class="modal-header">

									<h5 class="modal-title">
										Update Task
									</h5>

									<button type="button"
										class="btn-close btn-close-white"
										data-bs-dismiss="modal"></button>

								</div>

								<form action="/todolist/updatetask"
									method="post">

									<div class="modal-body">

										<input type="hidden"
											name="id"
											value="<%= task.getId() %>">

										<div class="mb-3">

											<label class="form-label">
												Task Name
											</label>

											<input type="text"
												name="name"
												class="form-control"
												value="<%= task.getName() %>"
												required>

										</div>

										<div class="mb-3">

											<label class="form-label">
												Duration
											</label>

											<input type="text"
												name="duration"
												class="form-control"
												value="<%= task.getDuration() %>"
												required>

										</div>

									</div>

									<div class="modal-footer">

										<button type="button"
											class="btn btn-secondary"
											data-bs-dismiss="modal">

											Close

										</button>

										<button type="submit"
											class="btn save-btn">

											Save Changes

										</button>

									</div>

								</form>

							</div>

						</div>

					</div>



					<!-- Delete Modal -->

					<div class="modal fade"
						id="deleteModal<%= task.getId() %>"
						tabindex="-1">

						<div class="modal-dialog modal-dialog-centered">

							<div class="modal-content">

								<div class="modal-header bg-danger">

									<h5 class="modal-title text-white">
										Delete Task
									</h5>

									<button type="button"
										class="btn-close btn-close-white"
										data-bs-dismiss="modal"></button>

								</div>

								<div class="modal-body text-center">

									<h5>
										Are you sure you want to delete this task?
									</h5>

									<p class="text-muted mt-2">
										This action cannot be undone.
									</p>

								</div>

								<div class="modal-footer">

									<button type="button"
										class="btn btn-secondary"
										data-bs-dismiss="modal">

										Cancel

									</button>

									<a href="/todolist/deletetask?id=<%= task.getId() %>"
										class="btn btn-danger">

										Delete

									</a>

								</div>

							</div>

						</div>

					</div>

					<%

						}

					}else{

					%>

					<tr>

						<td colspan="5"
							class="no-task">

							No Tasks Available

						</td>

					</tr>

					<%

					}

					%>

				</tbody>

			</table>

			<!-- Back Button -->

			<div class="text-center mt-4">

				<a href="/todolist/home"
					class="btn btn-outline-secondary back-btn">

					<i class="bi bi-arrow-left"></i>

					Back To Home

				</a>

			</div>

		</div>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>