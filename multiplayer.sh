#!/bin/bash

# Server and application directories
SERVER_DIR="/home/nemanja/Desktop/MATFWars/MATFWars/build-server-Desktop_Qt_6_6_0_GCC_64bit-Debug"
APPLICATION_DIR="/home/nemanja/Desktop/MATFWars/build-MATFWars-Desktop_Qt_6_6_0_GCC_64bit-Debug"

# Configure and compile the server
cd "$SERVER_DIR" || exit
cmake . || exit  # Configure the CMake project
cmake --build .  # Build the project

# Run the server in a new terminal
qterminal -e bash -c "./server1" &

# Give the server some time to start
sleep 5

# Configure and compile the first application
cd "$APPLICATION_DIR" || exit
cmake . || exit  # Configure the CMake project
cmake --build .  # Build the project

# Run the first client application in a new terminal
qterminal -e bash -c "./MATFWars" &

# Configure and compile the second application
# (Only necessary if the second client is different; otherwise, skip this step)

# Run the second client application in a new terminal
qterminal -e bash -c "./MATFWars" &

