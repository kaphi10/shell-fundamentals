#!/bin/bash

TODO_FILE="todo.txt"

touch "$TODO_FILE"

while true
do
    echo ""
    echo "=============================="
    echo "      TO-DO LIST MANAGER"
    echo "=============================="
    echo "1. View all tasks"
    echo "2. Add a new task"
    echo "3. Delete a task"
    echo "4. Exit"
    echo "=============================="

    read -p "Choose an option [1-4]: " choice

    case $choice in
        1)
            echo ""
            echo "Your Tasks:"
            echo "-----------"

            if [ ! -s "$TODO_FILE" ]; then
                echo "No tasks found."
            else
                nl -w2 -s". " "$TODO_FILE"
            fi
            ;;

        2)
            echo ""
            read -p "Enter new task: " task

            if [ -z "$task" ]; then
                echo "Task cannot be empty."
            else
                echo "$task" >> "$TODO_FILE"
                echo "Task added successfully."
            fi
            ;;

        3)
            echo ""
            echo "Current Tasks:"
            echo "--------------"

            if [ ! -s "$TODO_FILE" ]; then
                echo "No tasks to delete."
            else
                nl -w2 -s". " "$TODO_FILE"
                echo ""
                read -p "Enter task number to delete: " task_number

                if [[ "$task_number" =~ ^[0-9]+$ ]]; then
                    total_tasks=$(wc -l < "$TODO_FILE")

                    if [ "$task_number" -ge 1 ] && [ "$task_number" -le "$total_tasks" ]; then
                        sed -i "${task_number}d" "$TODO_FILE"
                        echo "Task deleted successfully."
                    else
                        echo "Invalid task number."
                    fi
                else
                    echo "Please enter a valid number."
                fi
            fi
            ;;

        4)
            echo "Exiting To-Do List Manager. Goodbye!"
            break
            ;;

        *)
            echo "Invalid option. Please choose between 1 and 4."
            ;;
    esac
done