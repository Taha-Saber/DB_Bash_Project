#!/bin/bash
DB_FILE="employees.db"

#***===========================================***
add_employee() {

    read -p "Enter Employee ID: " id
    read -p "Enter Employee Name: " name
    read -p "Enter Employee Job: " job

    echo "$id:$name:$job" >> "$DB_FILE"

    echo "Employee added successfully!"
}
#***===========================================***
view_employees() {
    echo "=============================="
    echo "        Employee List"
    echo "=============================="

    cat "$DB_FILE"
}
#***=========================================***
update_employee() {
    read -p "Enter Employee ID to update: " id

    if grep -q "^$id:" "$DB_FILE"; then

        read -p "Enter New Name: " name
        read -p "Enter New Job: " job

        sed -i "s/^$id:.*/$id:$name:$job/" "$DB_FILE"

        echo "Employee updated successfully!"

    else
        echo "Employee not found!"
    fi
}

#***=========================================***
delete_employee() {
    read -p "Enter Employee ID to delete: " id

    if grep -q "^$id:" "$DB_FILE"; then

        sed -i "/^$id:/d" "$DB_FILE"

        echo "Employee deleted successfully!"

    else
        echo "Employee not found!"
    fi
}
#***=========================================***
while true
do
    
    echo "=============================="
    echo " Employee Management System"
    echo "=============================="

    echo "1. Add Employee"
    echo "2. View Employees"
    echo "3. Update Employee"
    echo "4. Delete Employee"
    echo "5. Exit"

    echo ""

    read -p "Choose an option: " choice
    if [ "$choice" -eq 1 ]; then
    add_employee

elif [ "$choice" -eq 2 ]; then
    view_employees

elif [ "$choice" -eq 3 ]; then
    update_employee

elif [ "$choice" -eq 4 ]; then
    delete_employee

elif [ "$choice" -eq 5 ]; then
    echo "Goodbye!"
    break

else
    echo "Invalid option!"
fi
done

