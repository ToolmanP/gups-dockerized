FROM toolmanp/ubuntu:22.04-zpoline AS builder

RUN apt update && apt upgrade -y
RUN apt install libmpich-dev build-essential -y
RUN apt clean
WORKDIR /work
ADD . .
RUN make
RUN cp gups_vanilla gups_nonpow2 gups_opt /usr/local/bin/


FROM toolmanp/ubuntu:22.04-zpoline
RUN apt update && apt upgrade -y
RUN apt install mpich -y
RUN apt clean
COPY --from=builder /usr/local/bin/* /usr/local/bin/
