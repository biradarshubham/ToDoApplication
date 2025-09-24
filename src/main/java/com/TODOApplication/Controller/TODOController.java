package com.TODOApplication.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import com.TODOApplication.Entity.Todo;
import com.TODOApplication.Service.TODOService;

@Controller
//@RequestMapping("/task")
public class TODOController {

    @Autowired
    private TODOService todoService;

    // List all tasks
    @RequestMapping(path = "/getall" ,method=RequestMethod.GET)
    public String getAllTasks(Model model) {
        List<Todo> tasks = todoService.getAllTodos();
        model.addAttribute("tasks", tasks);
        return "index";
    }

    // Show new task form
    @RequestMapping(path = "/new" ,method = RequestMethod.GET)
    public String showCreateForm(Model model) {
        model.addAttribute("todo", new Todo());
        System.out.println("aarya");
        return "form";
    }

    // Save task (create)
    @RequestMapping(path = "/save" ,method = RequestMethod.POST)
    public ModelAndView saveTask(@ModelAttribute Todo todo,	ModelAndView mv) {
        todoService.saveTODO(todo);
        mv.addObject("message","Task Added Successfully...");
        mv.setViewName("redirect:/getall");
        return mv;
    }

    // Delete a task
    @RequestMapping(path = "/delete/{id}" )
    public String deleteTask(@PathVariable Long id) {
        todoService.deleteTODO(id);
        return "redirect:/getall";
    }
    
    @RequestMapping(path = "/edit/{id}")
    public String editTaskForm(@PathVariable Long id, Model model) {
        Todo t=todoService.getTodoById(id);
        if(t!=null) {
        	model.addAttribute("tasks", t);
        }
        return "update";
    }
    
    @RequestMapping(path = "/edit/update/{id}" ,method = RequestMethod.POST)
    public String updateTask(@PathVariable long id,@ModelAttribute Todo todo) {
        todoService.updateTodo(id,todo);
        return "redirect:/getall";
    }
}
