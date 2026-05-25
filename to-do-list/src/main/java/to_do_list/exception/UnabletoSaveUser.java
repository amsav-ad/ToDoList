package to_do_list.exception;

public class UnabletoSaveUser extends RuntimeException {
	public UnabletoSaveUser(String message) {
		super(message);
	}
}
