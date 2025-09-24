package com.TODOApplication.Repository;

import java.util.List;
import java.util.Optional;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.persistence.TypedQuery;
import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.TODOApplication.Entity.Todo;

@Repository
public class TODORepository {
	
	@Autowired
	private EntityManager entityManager;
	@Autowired
	private EntityTransaction transaction;
	
	public List<Todo> findAll(){
		String query="SELECT t FROM Todo t";
		Query q=entityManager.createQuery(query);
		List<Todo> list=q.getResultList();
		return list;
	}
	
	public Todo findTODOById(Long id){
		Todo todo = entityManager.find(Todo.class, id);
		Optional<Todo> op= Optional.ofNullable(todo);
		if(op.isPresent()) {
			return op.get();
		}
		return null;
	}
	

	public Todo save(Todo todo) {
		transaction.begin();
		entityManager.persist(todo);
		transaction.commit();
		return todo;
	}
	

	public void updateTodo(long id,Todo newTodo) {
		 Todo oldTodo =findTODOById(id);
	        if(oldTodo!=null) {
	            oldTodo.setTaskContent(newTodo.getTaskContent());
	            oldTodo.setCompletionStatus(newTodo.getCompletionStatus());
	            transaction.begin();
	            entityManager.merge(oldTodo);
	            transaction.commit();
	        }
	}

	public void deleteTODOById(Long id) {
		Todo todo = entityManager.find(Todo.class, id);
		if(todo!=null) {
			transaction.begin();
			entityManager.remove(todo);
			transaction.commit();
		}
	}
	
}








