<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Update User | To-Do App</title>

<!-- Bootstrap -->

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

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
	background:linear-gradient(135deg, #7c3aed, #5b21b6);
	min-height:100vh;
	display:flex;
	justify-content:center;
	align-items:center;
	padding:20px;
}

.update-card{
	background:white;
	width:100%;
	max-width:520px;
	padding:40px;
	border-radius:25px;
	box-shadow:0 10px 30px rgba(0,0,0,0.2);
	animation:fadeIn 1s ease;
}

.update-card h2{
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

.password-box{
	position:relative;
}

.password-box i{
	position:absolute;
	top:50%;
	right:15px;
	transform:translateY(-50%);
	cursor:pointer;
	color:#666;
}

.update-btn{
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

.update-btn:hover{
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
	margin-top:20px;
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

	.update-card{
		padding:30px 20px;
	}
}

</style>

</head>

<body>

	<div class="update-card">

		<h2>Update User</h2>

		<form action="/todolist/updateuser"
			method="post">

			<!-- Hidden ID -->

			<input type="hidden"
				name="id"
				value="${user.id}">

			<!-- Name -->

			<div class="mb-3">

				<label class="form-label">
					Name
				</label>

				<input type="text"
					name="name"
					class="form-control"
					value="${user.name}"
					required>

			</div>

			<!-- Email -->

			<div class="mb-3">

				<label class="form-label">
					Email ID
				</label>

				<input type="email"
					name="email"
					class="form-control"
					value="${user.email}"
					required>

			</div>

			<!-- Password -->

			<div class="mb-4">

				<label class="form-label">
					Password
				</label>

				<div class="password-box">

					<input type="password"
						name="password"
						id="password"
						class="form-control"
						value="${user.password}"
						required>

					<i class="bi bi-eye-slash"
						id="togglePassword"></i>

				</div>

			</div>

			<!-- Message -->

			<h4>${msg}</h4>

			<!-- Update Button -->

			<button type="submit"
				class="update-btn">

				Update User

			</button>

			<!-- Back Button -->

			<a href="/todolist/home"
				class="btn btn-outline-light bg-secondary w-100 mt-3 back-btn">

				<i class="bi bi-arrow-left me-2"></i>

				Back To Home

			</a>

		</form>

	</div>

	<script>

		const togglePassword =
			document.getElementById("togglePassword");

		const password =
			document.getElementById("password");

		togglePassword.addEventListener("click",
			function(){

			const type =
				password.getAttribute("type")
				=== "password"
				? "text"
				: "password";

			password.setAttribute("type", type);

			this.classList.toggle("bi-eye");

			this.classList.toggle("bi-eye-slash");
		});

	</script>

</body>

</html>