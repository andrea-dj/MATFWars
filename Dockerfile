# Use an official image as a parent image
FROM ubuntu:latest

# Set the working directory
WORKDIR /app

# Install Qt and other necessary packages
RUN apt-get update && apt-get install -y \
    build-essential libgl1-mesa-dev\
    qt6-base-dev \
    cmake \
    g++ 
    # Add any other packages your application requires

# Copy the current directory contents into the container
COPY . .

# Build your application
RUN mkdir build

# Run CMake to configure the project and generate a build system
# inside the 'build' directory
RUN cmake -B build -S ./MATFWars

# Build the application in the 'build' directory
RUN cmake --build build

# Specify the command to run your application
CMD ["./build/MATFWars"]  # Adjust the path to your actual executable