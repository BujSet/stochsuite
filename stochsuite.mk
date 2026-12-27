RNG_LIB := $(STOCHSUITE_HOME)/rngs/software
RNG_SRCS := $(wildcard $(RNG_LIB)/*.cpp) 
CPP := g++
# Use make DEBUG=1 for both the RNG objects and the applications.
ifneq ($(filter 1 yes true,$(DEBUG)),)
    OPT_FLAGS := -Og -g
else
    OPT_FLAGS := -O3
endif

COMMON_CFLAGS := -c -std=c++11 -Wall $(OPT_FLAGS) -lm
PLATFORM_CFLAGS :=
LFLAGS := -std=c++11 -Wall $(OPT_FLAGS)
UNAME := $(shell uname)
OS := $(shell uname -s)
ARCH := $(shell uname -m)
