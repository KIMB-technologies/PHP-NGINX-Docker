#!/bin/sh

# stop the container if a startup step fails (e.g. invalid nginx config)
set -e

if [ -f "/startup-before.sh" ]; then
	sh /startup-before.sh
fi;
nginx -g 'pid /tmp/nginx.pid;'
# replace the shell, s.t., php-fpm receives the stop signal
exec php-fpm