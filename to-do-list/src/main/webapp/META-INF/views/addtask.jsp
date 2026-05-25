<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Add Task | To-Do App</title>

<!-- Bootstrap -->

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Google Fonts -->

<link
	href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">

<style>

*{
	margin:0;
	padding:0;
	box-sizing:border-box;
	font-family:'Outfit', sans-serif;
}

body{
	background:#f5f3ff;
	min-height:100vh;
}

.navbar{
	background:#7c3aed;
	padding:15px 30px;
	box-shadow:0 4px 10px rgba(0,0,0,0.1);
}

.navbar-brand{
	color:white !important;
	font-size:24px;
	font-weight:600;
}

.container-box{
	display:flex;
	justify-content:center;
	align-items:center;
	padding:50px 20px;
}

.task-card{
	background:white;
	width:100%;
	max-width:550px;
	padding:40px;
	border-radius:25px;
	box-shadow:0 10px 25px rgba(0,0,0,0.1);
	animation:fadeIn 1s ease;
}

.task-card h2{
	text-align:center;
	color:#5b21b6;
	font-weight:700;
	margin-bottom:30px;
}

.form-label{
	font-weight:500;
	color:#444;
}

.form-control{
	height:50px;
	border-radius:12px;
	border:1px solid #ccc;
	padding-left:15px;
}

.form-control:focus{
	border-color:#7c3aed;
	box-shadow:0 0 0 0.2rem rgba(124,58,237,0.2);
}

.add-btn{
	width:100%;
	height:50px;
	border:none;
	border-radius:12px;
	background:#7c3aed;
	color:white;
	font-size:17px;
	font-weight:500;
	transition:0.3s;
	margin-top:10px;
}

.add-btn:hover{
	background:#5b21b6;
	transform:translateY(-2px);
}

.back-btn{
	height:50px;
	border-radius:12px;
	font-size:16px;
	font-weight:500;
	display:flex;
	justify-content:center;
	align-items:center;
}

h4{
	text-align:center;
	color:#5b21b6;
	font-weight:700;
	margin-top:15px;
}

@keyframes fadeIn{

	from{
		opacity:0;
		transform:translateY(20px);
	}

	to{
		opacity:1;
		transform:translateY(0);
	}
}

@media(max-width:576px){

	.task-card{
		padding:30px 20px;
	}
}

</style>

</head>

<body>

	<!-- Navbar -->

	<nav class="navbar navbar-expand-lg">

		<div class="container-fluid">

			<a class="navbar-brand" href="#">
				TaskFlow
			</a>

		</div>

	</nav>

	<!-- Add Task Form -->

	<div class="container-box">

		<div class="task-card">

			<h2>Add New Task</h2>

			<form action="/todolist/addtask"
				method="post">

				<!-- Task Name -->

				<div class="mb-3">

					<label class="form-label">
						Task Name
					</label>

					<input type="text"
						name="name"
						class="form-control"
						placeholder="Enter task name"
						required>

				</div>

				<!-- Duration -->

				<div class="mb-3">

					<label class="form-label">
						Duration
					</label>

					<input type="text"
						name="duration"
						class="form-control"
						placeholder="Example : 2 Hours"
						required>

				</div>

				<!-- Message -->

				<h4>${msg}</h4>

				<!-- Add Button -->

				<button type="submit"
					class="add-btn">

					Add Task

				</button>

				<!-- Back Button -->

				<a href="/todolist/home"
					class="btn btn-outline-secondary w-100 mt-3 back-btn">

					Back To Home

				</a>

			</form>

		</div>

	</div>

</body>

</html>