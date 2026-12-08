#!/bin/bash
log=~/health.log
{
	echo "=== Health check: $(date) ==="
	
	if service nginx status > /dev/null 2>&1; then
		echo "Nginx: running"
	else
	        echo "Nginx: stopped, restarting"
        	sudo service nginx start
	fi
	
	echo "Disk usage:"
	df -h / | tail -1
	
	echo "Requests in access log:"
	wc -l < /var/log/nginx/access.log

	echo "Top visitors:"
        awk '{print $1}' /var/log/nginx/access.log | sort | uniq -c | sort -rn | head -3

	echo "Deleting backups older than 7 days:"
        find ~/backups -name "*.tar.gz" -mtime +7 -print -delete

} >> "$log" 2>&1
