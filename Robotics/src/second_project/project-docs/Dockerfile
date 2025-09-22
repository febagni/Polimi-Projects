# syntax=docker/dockerfile:1
FROM ubuntu:20.04
ENV TZ=Europe/Minsk
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone
ENV DEBIAN_FRONTEND=noninteractive
RUN apt -y update 
RUN apt -y upgrade
RUN apt -y install tmux nano vim curl gnupg
RUN sh -c 'echo "deb http://packages.ros.org/ros/ubuntu focal main" > /etc/apt/sources.list.d/ros-latest.list'
RUN curl -s https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc | apt-key add -
RUN apt -y update 
RUN apt install -y ros-noetic-desktop-full
RUN apt install -y python3-rosdep
RUN apt install -y vim nano gedit 
RUN apt install -y ros-noetic-rqt* ros-noetic-jsk* ros-noetic-visualization-tutorials ros-noetic-move-base
RUN apt -y update && apt install -y ros-noetic-plotjuggler-ros
RUN apt -y update && apt install -y ros-noetic-stage*
RUN apt -y update && apt install -y ros-noetic-gmapping
RUN apt -y update && apt install -y ros-noetic-slam-toolbox*
RUN apt -y update && apt install -y ros-noetic-move-base
RUN apt -y update && apt install -y ros-noetic-amcl ros-noetic-navfn ros-noetic-dwa-local-planner ros-noetic-carrot-planner
RUN apt -y update && apt install -y ros-noetic-teleop-twist-*
RUN apt -y update && apt install -y ros-noetic-ira-laser-tools ros-noetic-robot-localization
RUN apt -y update && apt install -y ros-noetic-teb-local-planner ros-noetic-global-planner ros-noetic-pointcloud-to-laserscan

ARG UNAME=simone
ARG UID=1000
ARG GID=1000
RUN groupadd -g $GID -o $UNAME
RUN useradd -m -u $UID -g $GID -o -s /bin/bash $UNAME
USER $UNAME
RUN echo "source /opt/ros/noetic/setup.bash" >> ~/.bashrc
RUN echo "source /home/simone/robotics/devel/setup.bash" >> ~/.bashrc

RUN echo "\"\e[5~\": history-search-backward" >> ~/.inputrc
RUN echo "\"\e[6~\": history-search-forward" >> ~/.inputrc


CMD /bin/bash
