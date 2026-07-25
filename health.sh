#!/bin/bash
#Colors
Red="\e[31m"
Green="\e[32m"
Yellow="\e[33m"
Blue="\e[34m"
Cyan="\e[36m"
Reset="\e[0m"

echo "..............................................................................."


echo -e "${Blue}                            SYSTEM HEALTH MONITOR   ${Reset}  "


echo "..............................................................................."
echo

#Displaying Hostname
host=$(hostname)
echo -e "${Green} Hostname: ${Reset} $host "

#Displaying current user
User=$(whoami)
echo -e "${Green} Current user : ${Reset} $User "

#Displaying Date and Time
DT=$(date)
echo -e "${Green} Date and Time: ${Reset} $DT " 

#Displaying uptime
Uptime=$(uptime)
echo -e "${Green} Uptime: ${Reset} $Uptime "

#Displaying IP Address
IP=$(hostname -I)
echo -e "${Green} IP Address: ${Reset} $IP "
echo

#seprators
echo "................................................................................" 

echo    
#Dislaying CPU Usage
cp=$(top -bn1 | grep "Cpu(s)" | sed 's/,/, /g' | awk '{print "CPU Usage: " 100-$8 "%"}')
echo -e "${Green} CPU Usage: ${Reset} $cp "
echo

#Displaying RAM usage
RAM=$(free -h | awk 'NR==2 {print "Total RAM: " $2 "\n Used RAM: " $3 "\n Free RAM: " $4 "\n Available RAM: " $7}')
echo -e "${Green} RAM Usage:${Reset} \n $RAM "
echo

#Displaying Disk Usage
dff=$(df -h / | awk 'NR==2 {print "Filesystem: " $1 "\n Total Size: " $2 "\n Used:" $3 "\n Avaliable: " $4 "\n Usage: " $5 "\n Mounted On: "$6}')
echo -e "${Green} Disk usage:${Reset}\n $dff "
echo

#Seprators:
echo "................................................................................"

echo      
#Displaying TOP Memory Consuming Processes
TM=$(ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 6)
echo -e "${Green} Top Memory Consuming Processes:${Reset}\n\n$TM "
echo 
