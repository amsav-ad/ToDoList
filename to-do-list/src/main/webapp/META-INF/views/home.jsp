<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html>

	<head>
		<meta charset="UTF-8">
		<title>Home | To-Do App</title>

		<!-- Bootstrap -->
		<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

		<!-- Bootstrap Icons -->
		<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

		<!-- Google Fonts -->
		<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap"
			rel="stylesheet">

		<style>
			* {
				margin: 0;
				padding: 0;
				box-sizing: border-box;
				font-family: 'Outfit', sans-serif;
			}

			body {
				background: #f5f3ff;
				min-height: 100vh;
			}

			.navbar {
				background: #7c3aed;
				padding: 15px 30px;
				box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
			}

			.navbar-brand {
				color: white !important;
				font-size: 24px;
				font-weight: 700;
			}

			.logout-btn {
				background: white;
				color: #7c3aed;
				border-radius: 10px;
				padding: 8px 18px;
				text-decoration: none;
				font-weight: 500;
				transition: 0.3s;
			}

			.logout-btn:hover {
				background: #ede9fe;
				color: #5b21b6;
			}

			.hero-section {
				padding: 60px 20px 30px;
				text-align: center;
			}

			.hero-section h1 {
				font-size: 45px;
				font-weight: 700;
				color: #5b21b6;
				margin-bottom: 10px;
			}

			.hero-section p {
				font-size: 18px;
				color: #666;
			}

			.card-container {
				padding: 20px;
			}

			.action-card {
				background: white;
				border-radius: 25px;
				padding: 35px 25px;
				text-align: center;
				box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
				transition: 0.3s;
				height: 100%;
			}

			.action-card:hover {
				transform: translateY(-5px);
			}

			.action-card i {
				font-size: 50px;
				color: #7c3aed;
				margin-bottom: 20px;
			}

			.action-card h3 {
				font-size: 24px;
				font-weight: 600;
				color: #333;
				margin-bottom: 10px;
			}

			.action-card p {
				color: #666;
				font-size: 15px;
				margin-bottom: 20px;
			}

			.action-btn {
				background: #7c3aed;
				color: white;
				padding: 10px 22px;
				border-radius: 12px;
				text-decoration: none;
				font-weight: 500;
				transition: 0.3s;
				display: inline-block;
			}

			.action-btn:hover {
				background: #5b21b6;
				color: white;
			}

			@media (max-width : 768px) {

				.hero-section h1 {
					font-size: 35px;
				}
			}
		</style>

	</head>

	<body>

		<!-- Navbar -->

		<nav class="navbar navbar-expand-lg">

			<div class="container-fluid">

				<a class="navbar-brand" href="#">TaskFlow</a>

				<a href="/todolist/logout" class="logout-btn">
					Logout
				</a>

			</div>

		</nav>

		<!-- Hero Section -->

		<div class="hero-section">

			<h1>Welcome to TaskFlow</h1>

			<p>
				Manage your daily tasks and stay productive every day.
			</p>

		</div>


		<!-- Cards -->

		<div class="container card-container">

			<div class="row g-4">

				<!-- Add Task -->

				<div class="col-md-4">

					<div class="action-card">

						<i class="bi bi-plus-circle-fill"></i>

						<h3>Add Task</h3>

						<p>
							Create and manage your daily tasks easily.
						</p>

						<a href="/todolist/addtaskpage" class="action-btn">
							Add Task
						</a>

						<br>
						<br>
						<p>
							${msg}
						</p>

					</div>

				</div>

				<!-- All Tasks -->

				<div class="col-md-4">

					<div class="action-card">

						<i class="bi bi-card-checklist"></i>

						<h3>All Tasks</h3>

						<p>
							View, update, and delete all your tasks.
						</p>

						<a href="/todolist/alltasks" class="action-btn">
							View Tasks
						</a>

					</div>

				</div>

				<!-- Update User -->

				<div class="col-md-4">

					<div class="action-card">

						<i class="bi bi-person-fill-gear"></i>

						<h3>Update User</h3>

						<p>
							Update your profile and account details.
						</p>

						<a href="/todolist/updateuserpage" class="action-btn">
							Update User
						</a>

					</div>

				</div>

			</div>

		</div>

	</body>

	</html>