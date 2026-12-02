# Shared build rules for C++ solutions.
# Per-problem Makefile: include ../../common.mk
#
# Every input test/N.txt is run through the solution, writing build/N.txt.

CXX      := g++
CXXFLAGS := -std=c++20 -O2 -Wall -Wextra

BUILD   := build
SRC     := src/main.cpp
INPUTS  := $(wildcard test/*.txt)
OUTPUTS := $(patsubst test/%,$(BUILD)/%,$(INPUTS))

ifeq ($(OS),Windows_NT)
    # Always use cmd.exe so behaviour is the same from cmd, PowerShell or Git Bash.
    SHELL  := cmd.exe
    TARGET := $(BUILD)/main.exe
    win     = $(subst /,\,$1)
    RUN     = $(call win,$(TARGET)) < $(call win,$<) > $(call win,$@)
    MKDIR  := if not exist $(BUILD) mkdir $(BUILD)
    RMDIR  := if exist $(BUILD) rmdir /s /q $(BUILD)
else
    TARGET := $(BUILD)/main
    RUN     = ./$(TARGET) < $< > $@
    MKDIR  := mkdir -p $(BUILD)
    RMDIR  := rm -rf $(BUILD)
endif

.PHONY: all run clean

all: run

$(BUILD):
	@$(MKDIR)

$(TARGET): $(SRC) | $(BUILD)
	$(CXX) $(CXXFLAGS) -o $@ $<

$(BUILD)/%.txt: test/%.txt $(TARGET)
	$(RUN)

run: $(OUTPUTS)

clean:
	@$(RMDIR)
