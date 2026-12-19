FROM ubuntu:22.04

RUN apt-get update && apt-get install -y bash

WORKDIR /app

COPY app.sh .

RUN chmod +x app.sh

VOLUME ["/app/logs"]

ENV LOG_PATH=/app/logs

ENTRYPOINT ["/bin/bash"]

CMD ["app.sh"]
