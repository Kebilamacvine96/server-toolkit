#!/bin/bash

#Global variables

RUNNING=true

#Log action

log_action(){
echo "$(date "+%Y-%m-%d %H:%M:%S") - $1" >>  activity.log
}

#System Check

system_check(){
echo "Daily Server Report"
echo "==================="
echo
echo "Current User:"
whoami
echo

echo "Disk Usage:"
df -h
echo

echo "Memory Usage:"
free -h
echo

echo "Today's Date:"
date
}

#Show system info

show_system_info() {
 echo
 uname -a
log_action "Viewed System Information"

}

# Show disk usage
show_disk_usage(){
echo 
df -h
log_action "View Disk Usage"
}
# Show memory usage
show_memory_usage(){
echo
free -h
log_action "Check memory usage"
}
#Show current User 
show_current_user(){
echo
whoami
log_action "View current user"
}
#generate report 
generate_report(){
echo
# Testing to see i the report folder exist
if [ -d "reports" ]
  then
    echo "Report folder already exists."
else
    mkdir reports
    echo "Report folder created successfully."
fi

   TODAY=$(date +%F)
   REPORT_NAME="daily-report-$TODAY.txt"

  system_check > reports/$REPORT_NAME

   log_action "Generated Daily report"

  echo
  echo "Report generated successfully!"
  echo "Saved to:"
  echo "reports/$REPORT_NAME"
}

echo

#backing up reports 
backup_reports(){

echo

#check if the report folder exists

if [ -d "reports" ]
then 
   echo "Found the reports folder ."
else 
   echo "No reports folder found."
   return 
fi

# Check if the backup folder exists
if [ -d "backup-folder" ]
then
    echo "Backup folder already exists."
else
    mkdir backup-folder
    echo "Backup folder created successfully."
fi



# Create today's date 
TODAY=$(date "+%Y-%m-%d %H:%M:%S")
BACKUP_NAME="reports-backup-$TODAY.tar.gz"

#create the compressed backup
tar -czvf "backup-folder/$BACKUP_NAME" reports/

# if statement for if the backup was successfull or not  
if [ $? -eq 0 ]
then

#Log the action 
log_action "Backed up reports"

echo "Reports backed up successfully!"
echo "Saved to:"
echo "backedup-folder/$BACKUP_NAME"

else
    echo
    echo "Backup failed."
fi

}

#View activity logs
view_activity_log(){

echo 

#Checking to see if the activity.log file exist 
if [ -f "activity.log" ]
then
   cat activity.log
else
   echo "No activity log found."
fi

}
#The Goodbye option which exist the loop
goodbye(){
echo
echo "Goodbye!"
 RUNNING=false
}

invalid_option(){
echo
echo "Invalid option"
}

#The loop that keeps the program running untill it is exited 
while [ "$RUNNING" = true ]
do
  clear

#The Menu or options that is been displayed 

echo "========================================================================"
echo
echo "               PRODUCTION CLOUD SERVER MANAGEMENT TOOL                              "
echo "========================================================================"
echo "    Monitoring feature in development"
echo
echo "1. System Information"
echo "2. Disk Usage"
echo "3. Memory Usage"
echo "4. Current User"
echo "5. General Daily Report"
echo "6. Back up Reports"
echo "7. View Activity Log "
echo "8. Exit"

#Reads input from the keyboard
read -p "Choose an Option:" OPTION

#Case in charge of calling and running the function
case $OPTION in 
(1)
     show_system_info
    ;;
(2)
    show_disk_usage
    ;;
(3)
    show_memory_usage
    ;;
(4)
   show_current_user
    ;;
(5)
   generate_report
  ;;

(6)
   backup_reports
    ;;
(7)
   view_activity_log
    ;;

(8)
   goodbye
    ;;
 (*)
    invalid_option
    ;;
esac

if [ "$RUNNING" = true ]
  then
      read -p "Press Enter to continue..."
 fi
echo
done

