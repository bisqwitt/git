FROM gitea/gitea:latest
COPY start.sh /opt/start.sh
ENTRYPOINT ["/bin/sh", "/opt/start.sh"]