FROM teddysun/xray
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
COPY config.json.template /etc/xray/config.json.template
ENTRYPOINT ["/entrypoint.sh"]
