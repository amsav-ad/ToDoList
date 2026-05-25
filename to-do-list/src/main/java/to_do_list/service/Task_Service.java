package to_do_list.service;

import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;

import to_do_list.repository.UserRepository;

import to_do_list.dto.TaskDto;
import to_do_list.entity.Tasks;
import to_do_list.entity.User;
import to_do_list.repository.TaskRepository;

@Service
public class Task_Service implements TaskService {

	@Autowired
	private TaskRepository repo;

	@Autowired
	private UserRepository user_repo;

	@Override
	public Optional<Tasks> addTask(TaskDto task, String email) {
		User user = user_repo.findByEmail(email);
		task.setUser(user);
		Tasks save = repo.save(convert(task));
		return Optional.ofNullable(save);
	}

	@Override
	public void deleteTask(Integer id) {
		repo.deleteById(id);
	}

	public static Tasks convert(TaskDto task) {
		Tasks tasks = new Tasks();
		BeanUtils.copyProperties(task, tasks);
		return tasks;
	}

	@Override
	public Tasks updateTask(TaskDto taskDto) {

		Tasks task = repo.findById(taskDto.getId()).orElse(null);

		if (task != null) {

			task.setName(taskDto.getName());

			task.setDuration(taskDto.getDuration());

			task.setUser(taskDto.getUser());

			return repo.save(task);
		}

		return null;
	}

}
