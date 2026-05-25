package to_do_list.exception;

public class UserNotExist extends RuntimeException {
	public UserNotExist(String message) {
		super(message);
	}
}
