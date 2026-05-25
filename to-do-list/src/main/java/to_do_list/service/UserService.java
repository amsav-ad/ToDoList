package to_do_list.service;

import java.util.Optional;

import to_do_list.dto.LoginUserDto;
import to_do_list.dto.NewUserDto;
import to_do_list.entity.User;

public interface UserService {
	public Optional<User> registeruser(NewUserDto user);

	public Optional<User> login(LoginUserDto user);
	
	public Optional<User> updateuser(NewUserDto user,String email);
}
