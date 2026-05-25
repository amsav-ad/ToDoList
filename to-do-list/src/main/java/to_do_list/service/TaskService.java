package to_do_list.service;

import java.util.Optional;

import to_do_list.dto.TaskDto;
import to_do_list.entity.Tasks;

public interface TaskService {
	public Optional<Tasks> addTask(TaskDto task,String email);
	
	public void deleteTask(Integer id);
	
	public Tasks updateTask(TaskDto task);
}
