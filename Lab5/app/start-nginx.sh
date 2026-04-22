#!/bin/sh

IP=$(hostname -i)
HOST=$(hostname)

sed "s/<!--IP-->/$IP/; s/<!--HOST-->/$HOST/; s/<!--VERSION-->/$VERSION/" /usr/share/nginx/html/index.html > /usr/share/nginx/html/tmp.html

mv /usr/share/nginx/html/tmp.html /usr/share/nginx/html/index.html

nginx -g "daemon off;"
