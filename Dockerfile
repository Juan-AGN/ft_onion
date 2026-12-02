FROM nginx:latest

RUN apt-get update && apt-get install -y tor && apt install && apt install -y openssh-server

COPY ./sshd_config /etc/ssh/sshd_config

COPY ./conf/nginx.conf /etc/nginx/nginx.conf

RUN mkdir -p /var/www/onion /var/lib/tor/ft_onion && chown -R debian-tor:debian-tor /var/lib/tor/ft_onion && chmod 700 /var/lib/tor/ft_onion

COPY ./torrc /etc/tor/torrc
COPY ./conf/nginx.conf /etc/nginx/nginx.conf
COPY ./page/* /var/www/onion/
COPY ./entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]