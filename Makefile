CXX := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -Iinclude

SRCS := src/main.cpp src/Person.cpp src/Inmate.cpp src/Staff.cpp
BUILD_DIR := build

ifeq ($(OS),Windows_NT)
	TARGET := $(BUILD_DIR)/alcatraz.exe
	MKDIR := if not exist $(BUILD_DIR) mkdir $(BUILD_DIR)
	RM := if exist $(BUILD_DIR) rmdir /s /q $(BUILD_DIR)
else
	TARGET := $(BUILD_DIR)/alcatraz
	MKDIR := mkdir -p $(BUILD_DIR)
	RM := rm -rf $(BUILD_DIR)
endif

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(SRCS) include/Person.h include/Inmate.h include/Staff.h
	$(MKDIR)
	$(CXX) $(CXXFLAGS) $(SRCS) -o $(TARGET)

run: all
	$(TARGET)

clean:
	$(RM)
