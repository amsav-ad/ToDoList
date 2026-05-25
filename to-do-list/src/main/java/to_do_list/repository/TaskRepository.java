package to_do_list.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import to_do_list.entity.Tasks;

@Repository
public interface TaskRepository extends JpaRepository<Tasks,Integer>{
	
}
