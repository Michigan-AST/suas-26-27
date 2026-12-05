# Ubuntu
FROM ubuntu:24.04

# Basic dependencies
RUN apt update && apt install -y \
    bash \
    curl \
    git \
    sudo

# Copy PX4 Autopilot Setup into the Docker Container
COPY src/PX4-Autopilot/Tools/setup/ /tmp/px4-setup/

# Run PX4 Setup inside the container (skip NuttX ARM cross-toolchain since SITL runs natively)
RUN RUNS_IN_DOCKER=true bash /tmp/px4-setup/ubuntu.sh --no-nuttx && rm -rf /tmp/px4-setup

# the container runs as root but the source is bind-mounted in from the
# host (owned by the host user), so git refuses it as "dubious ownership"
RUN git config --global --add safe.directory '*'

# Headless because docker doesn't have a GUI
ENV HEADLESS=1

# Change directory to PX4 Autopilot folder
WORKDIR /PX4-Autopilot

# make px4_sitl gz_x500 (Make gazebo simulation for the x500 drone)

ARG MODE="px4_sitl"
ENV MODE=${MODE}

CMD ["/bin/sh", "-c", "exec make \"${MODE}\" gz_rc_cessna"]

# to make for an ARM controller instead (like on the drone)
# we have to run `make px4_fmu-v6x_default` instead of 
# `make px4_sitl`.
