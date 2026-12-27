FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    bash \
    fortune-mod \
    cowsay \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

COPY wisecow.sh /wisecow.sh

RUN chmod +x /wisecow.sh

WORKDIR /

ENV PATH="/usr/games:$PATH"

EXPOSE 4499

CMD ["/bin/bash", "/wisecow.sh"]