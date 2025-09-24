package com.TODOApplication.Service;

import java.util.List;
import java.util.Optional;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.TODOApplication.Entity.Todo;
import com.TODOApplication.Repository.TODORepository;

@Service
public class TODOService {

    @Autowired
    private TODORepository todoRepository;
    
    public Todo saveTODO(Todo todo) {
        return todoRepository.save(todo);
    }

    public List<Todo> getAllTodos(){
        return todoRepository.findAll();
    }

    public Todo getTodoById(Long id) {
        return todoRepository.findTODOById(id);
    }

    public boolean updateTodo(Long id, Todo newTodo) {
//        Optional<Todo> todoOldBox = todoRepository.findTODOById(id);
//        if(todoOldBox.isPresent()) {
//            Todo oldTodo = todoOldBox.get();
//            oldTodo.setTaskContent(newTodo.getTaskContent());
//            oldTodo.setCompletionStatus(newTodo.isCompletionStatus());
//            todoRepository.updateTodo(id,oldTodo);
//            return true;
//        }
//        return false;
    	todoRepository.updateTodo(id,newTodo);
    	return true;
    }

    public void deleteTODO(Long id) {
        todoRepository.deleteTODOById(id);
        System.out.println(id);
    }
}
