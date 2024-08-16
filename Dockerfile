FROM ubuntu:latest

WORKDIR /app

COPY . .

RUN apt-get update && \ 
    apt-get install -y \
    build-essential \
    libgl1-mesa-dev \
    qt6-base-dev \ 
    cmake \
    g++ && \
    apt-get clean


RUN mkdir -p build && \
    cmake -B build -S ./MATFWars && \
    cmake --build build

CMD ["./build/MATFWars"]


