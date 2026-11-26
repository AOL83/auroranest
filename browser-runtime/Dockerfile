FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends firefox-esr xvfb x11vnc openbox novnc websockify nginx ca-certificates fonts-dejavu-core tini x11-utils && rm -rf /var/lib/apt/lists/*
RUN useradd -m -u 1000 -s /bin/bash aurora && mkdir -p /workspace /home/aurora/Downloads /tmp/nginx && chown -R aurora:aurora /home/aurora /workspace /tmp/nginx
COPY nginx.conf /etc/nginx/nginx.conf
COPY start.sh /usr/local/bin/start-browser
RUN chmod 755 /usr/local/bin/start-browser
ENV HOME=/home/aurora DISPLAY=:99
USER aurora
EXPOSE 8080
ENTRYPOINT ["/usr/bin/tini","--","/usr/local/bin/start-browser"]
