#!/bin/sh

IP=$(hostname -i)
HOST=$(hostname)

sed "s/<!--IP-->/$IP/; s/<!--HOST-->/$HOST/; s/<!--VERSION-->/$VERSION/" /app/index.html > /app/tmp.html

mv /app/tmp.html /app/index.html

httpd -f -p 8080 -h /app
