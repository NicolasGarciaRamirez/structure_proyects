FROM gcc:13

WORKDIR /app

RUN apt-get update && apt-get install -y \
    vim \
    make \
    && rm -rf /var/lib/apt/lists/*

COPY c-tool.sh /usr/local/bin/c
RUN chmod +x /usr/local/bin/c

# COPY . .

CMD ["bash"]
