package to_do_list.service;

import java.util.Optional;

import org.jspecify.annotations.Nullable;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import to_do_list.dto.LoginUserDto;
import to_do_list.dto.NewUserDto;
import to_do_list.entity.User;
import to_do_list.exception.EmailAlreadyExists;
import to_do_list.exception.GlobalExceptionHandler;
import to_do_list.exception.InvalidCredentials;
import to_do_list.exception.UserNotExist;
import to_do_list.repository.UserRepository;

@Service
public class User_Service implements UserService {

	private final GlobalExceptionHandler globalExceptionHandler;

	@Autowired
	private UserRepository repo;
	
	@Autowired
	private BCryptPasswordEncoder encoder;

	User_Service(GlobalExceptionHandler globalExceptionHandler) {
		this.globalExceptionHandler = globalExceptionHandler;
	}

	@Override
	public Optional<User> registeruser(NewUserDto user) {
		User exists = repo.findByEmail(user.getEmail());		
		if (exists != null)
			throw new EmailAlreadyExists("User Already Exists");
		String password = encoder.encode(user.getPassword());
		user.setPassword(password);
		User save = repo.save(convert(user));
		return Optional.ofNullable(save);
	}

	public static User convert(NewUserDto user) {
		User user2 = new User();
		BeanUtils.copyProperties(user, user2);
		return user2;
	}

	@Override
	public Optional<User> login(LoginUserDto user) {
		User byEmail = repo.findByEmail(user.getEmail());
		if (byEmail == null)
			throw new UserNotExist("User Does not Exist");
		else if (!encoder.matches(user.getPassword(),byEmail.getPassword())) {
			
			throw new InvalidCredentials("Invalid Credentials");
		}
		return Optional.ofNullable(byEmail);
	}

	@Override
	public Optional<User> updateuser(NewUserDto user, String email) {
		@Nullable
		String password = encoder.encode(user.getPassword());
		user.setPassword(password);
		User update = repo.save(convert(user));
		return Optional.ofNullable(update);
	}
}
