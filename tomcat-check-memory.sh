#!/usr/bin/env bash
# Monitor the memory used by the Tomcat process on a Unix machine.
# Send an email when memory usage exceeds a configured threshold.
# Configure the threshold and recipient before adding the script to cron.

# Configuration part
# Numbers of MegaByte which should not be passed
threshold=150;
# Mail to notify in case tomcat passes the threshold
mailToNotify="myself@mail.me";
# Mail sender
mailFrom="dying-tomcat@mail.com";

# Execution part
psaux=$(ps -aux --sort -rss | grep apache-tomcat | head -n 1);
mem=$(echo "$psaux" | tr -s " " | cut -d " " -f4);
host=$(hostname);
#echo "Tomcat memory is $mem";

memPassed=$(echo $mem'>'$threshold | bc)
if ((memPassed == 1))
then
    #echo "Memory Exceeded!";
    printf "Memory of Tomcat is now $mem MB!\nConsider restarting $host." | mail -s "Tomcat Memory limit exceeded" -r $mailFrom $mailToNotify
else
    #echo "Everything is ok";
fi;

 # 0 * * * * root bash /root/cronscript/tomcatcheck.sh >/dev/null 2>&1
