package to_do_list.exception;

public class EmailAlreadyExists extends RuntimeException {
	public EmailAlreadyExists(String message) {
		super(message);
	}
}
