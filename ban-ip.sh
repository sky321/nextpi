#!/bin/bash
logfile='/var/log/apache2/access.log.1'

echo "--------------------------------------"
date
echo "Datei erstellen...."

sudo awk '{print $1}' ${logfile} | sort | uniq -c | awk '{if($1>10)print $2}' > ban-ip.txt

while read ZEILE ; do
        IP=$(echo $ZEILE)
        HOST=$(echo $ZEILE | ip2host)

        if [[ $HOST =~ "vodafone" || $HOST =~ "telefonica" || $HOST =~ "fritz.box" ]];
        then
            echo $IP "---" $HOST 
            echo "Vodafone || Telefonica || Fritz - NOT BANNED"
        else
                echo $IP "---" $HOST
                cscli decision add -i $IP -d 200h
        fi

done < ban-ip.txt

echo "Datei100 erstellen...."

sudo awk '{print $1}' ${logfile} | sort | uniq -c | awk '{if($1>100)print $2}' > ban-ip.txt

while read ZEILE ; do
        IP=$(echo $ZEILE)
        HOST=$(echo $ZEILE | ip2host)

        if [[ $HOST =~ "vodafone" || $HOST =~ "telefonica" || $HOST =~ "fritz.box" ]];
        then
            echo $IP "---" $HOST
            echo "Vodafone || Telefonica || Fritz - NOT BANNED"
        else
                echo $IP "---" $HOST
                cscli decision add -i $IP -d 2000h
        fi

done < ban-ip.txt

