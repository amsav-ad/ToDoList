package to_do_list.exception;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ExceptionHandler;

@Controller
public class GlobalExceptionHandler {

	@ExceptionHandler(value = EmailAlreadyExists.class)
	public String emailexists(EmailAlreadyExists e, Model model) {
		model.addAttribute("msg", e.getMessage());
		return "register";
	}

	@ExceptionHandler(value = UnabletoSaveUser.class)
	public String unabletosaveuser(UnabletoSaveUser e, Model model) {
		model.addAttribute("msg", e.getMessage());
		return "register";
	}
	
	@ExceptionHandler(value = UserNotExist.class)
	public String usernotexist(UserNotExist e, Model model) {
		model.addAttribute("msg", e.getMessage());
		return "login";
	}
	
	@ExceptionHandler(value = InvalidCredentials.class)
	public String invalidcredentials(InvalidCredentials e, Model model) {
		model.addAttribute("msg", e.getMessage());
		return "login";
	}
	
	@ExceptionHandler(value = RuntimeException.class)
	public String task(RuntimeException e, Model model) {
		model.addAttribute("msg", e.getMessage());
		return "addtask";
	}
}
