package to_do_list.exception;

public class InvalidCredentials extends RuntimeException{
	public InvalidCredentials(String message) {
		super(message);
	}
}
