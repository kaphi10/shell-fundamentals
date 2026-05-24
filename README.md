# Introduction to Bashscripting- Interactive To-Do List Manager

This project is a simple interactive To-Do List Manager built with Bash scripting.  
It allows users to add, view, and delete tasks directly from the terminal.

Tasks are stored inside a file named `todo.txt` in the project root directory:

#### Main menu

![Main Menu](screenshot/listofactions.png)
> The script displays an interactive menu where the user can choose to view tasks, add a task, delete a task, or exit the program.
---
#### Add new task

![Add Task](screenshot/adding_task.png)
> The user selects option 2 and enters a new task. The task is saved into the ~/todo.txt file.
---
#### View all task

![View task list](screenshot/display_tasklist.png)
> The user selects option 1 to display all saved tasks. The nl command is used to show each task with a number.
---
#### Delete Task
![Delete Task From list](screenshot/delete_task.png)
> The user selects option 3, views the numbered tasks, and enters the task number to delete. The sed -i command removes the selected task from the file.