# OS Project — Linux System Manager

**Student:** Abdelrhman Ramzy

## Overview

A Linux system administration and automation project developed using Ubuntu 24.04 LTS and WSL 2.

## Features

- File and directory management.
- Text searching and processing.
- Permissions and user management.
- System information reporting.
- Automated backup and restoration.
- Interactive command-line menu.
- Programming examples in Python, C, C++, Java, and Bash.
- Git branching, merging, and conflict resolution.

## Installation

```bash
sudo apt update
sudo apt install -y git python3 build-essential default-jdk tree
git clone https://github.com/Ramzy-03/OS-Project.git
cd OS-Project
```

## Run the Project

```bash
bash scripts/menu.sh
```

Select option 1 first to initialize the sample files.

## Programming Examples

```bash
python3 programs/python/main.py

gcc programs/c/main.c -o programs/c/main
./programs/c/main

g++ programs/cpp/main.cpp -o programs/cpp/main
./programs/cpp/main

javac programs/java/Main.java
java -cp programs/java Main

bash programs/bash/main.sh
```

## Limitations

File restoration currently supports files backed up from the documents directory. The Bash calculator supports integers.

## AI Assistance

ChatGPT assisted with code generation, explanations, debugging, testing guidance, and documentation. Commands and runtime tests were executed by the student.