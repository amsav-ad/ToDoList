package to_do_list.controller;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;
import to_do_list.dto.LoginUserDto;
import to_do_list.dto.NewUserDto;
import to_do_list.dto.TaskDto;
import to_do_list.entity.Tasks;
import to_do_list.entity.User;
import to_do_list.exception.UnabletoSaveUser;
import to_do_list.exception.UserNotExist;
import to_do_list.repository.UserRepository;
import to_do_list.service.TaskService;
import to_do_list.service.UserService;

@Controller
@RequestMapping("todolist")
public class ToToListController {

	@Autowired
	private UserService service;

	@Autowired
	private TaskService task_service;

	@Autowired
	private UserRepository repo;

	
	@GetMapping("/index")
	public String index(Model model) {
		return "index";
	}

	@GetMapping("/registerpage")
	public String registerpage(Model model) {
		return "register";
	}

	@GetMapping("/loginpage")
	public String loginpage(Model model) {
		return "login";
	}

	@PostMapping("/register")
	public String registeruser(NewUserDto user, Model model) {
		User save = service.registeruser(user).orElseThrow(() -> new UnabletoSaveUser("Unable to save user"));
		return "login";
	}

	@PostMapping("/login")
	public String loginuser(LoginUserDto user, Model model, HttpSession session) {
		User login = service.login(user).orElseThrow(() -> new UserNotExist("Unable to login"));
		session.setAttribute("useremail", login.getEmail());
		return "home";
	}

	@PostMapping("/updateuser")
	public String updateuser(NewUserDto user, HttpSession session, Model model) {
		String email = (String) session.getAttribute("useremail");
		if (service.updateuser(user, email) != null) {
			return "home";
		} else {
			model.addAttribute("msg", "Details Not Updated");
			return "updateuser";
		}
	}

	@GetMapping("/updateuserpage")
	public String updateusepage(HttpSession session, Model model) {
		String email = (String) session.getAttribute("useremail");
		model.addAttribute("user", repo.findByEmail(email));
		return "updateuser";
	}

	@GetMapping("/addtaskpage")
	public String addtaskpage(HttpSession session, Model model) {
		String email = (String) session.getAttribute("useremail");
		model.addAttribute("user", repo.findByEmail(email));
		return "addtask";
	}

	@PostMapping("/addtask")
	public String addtask(TaskDto task, HttpSession session, Model model) {
		String email = (String) session.getAttribute("useremail");
		Tasks save = task_service.addTask(task, email).orElseThrow(() -> new RuntimeException("Can't Save this Task"));
		model.addAttribute("msg", "Task added Successfully");
		System.out.println(email);
		return "home";
	}

	@GetMapping("/alltasks")
	public String alltaskpage(HttpSession session, Model model) {
		String email = (String) session.getAttribute("useremail");
		model.addAttribute("tasks", repo.findByEmail(email).getTasks());
		return "alltask";
	}

	@GetMapping("/deletetask")
	public String deletetask(@RequestParam Integer id, HttpSession session, Model model) {
		task_service.deleteTask(id);
		String email = (String) session.getAttribute("useremail");
		model.addAttribute("tasks", repo.findByEmail(email).getTasks());
		return "alltask";
	}

	@PostMapping("/updatetask")
	public String updatetask(TaskDto task, HttpSession session, Model model) {

		String email = (String) session.getAttribute("useremail");

		task.setUser(repo.findByEmail(email));

		task_service.updateTask(task);

		model.addAttribute("tasks", repo.findByEmail(email).getTasks());

		return "alltask";
	}

	@GetMapping("logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "index";
	}

	@GetMapping("/home")
	public String home(HttpSession session, Model model) {

		String email = (String) session.getAttribute("useremail");

		if (email == null) {

			model.addAttribute("msg", "Please Login First");

			return "login";
		}

		model.addAttribute("email", email);

		return "home";
	}

}
