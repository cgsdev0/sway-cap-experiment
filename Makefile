C=gcc
CFLAGS=
CXX=g++
CXXFLAGS=-std=c++23
LDFLAGS=-lwayland-client
TARGET=thing

SRC=$(shell find . -type f -name '*.cpp')
CSRC=$(shell find . -type f -name '*.c')
OBJ=$(SRC:.cpp=.o)
COBJ=$(CSRC:.c=.o)
DEP=$(OBJ:.o=.d)

protocol:
	$(C) -c $(CFLAGS) $(CSRC)

%.d: %.cpp
	@$(CXX) $(CXXFLAGS) $< -MM -MT $(@:.d=.o) >$@


src/%.o: %.cpp
	$(CXX) -c $(CXXFLAGS) -o $@ $<


-include $(DEP)

.PHONY: clean
clean:
	rm -f *.o
	rm -f thing
	rm -f *.d

debug: clean
debug: CXXFLAGS += -g
debug: CFLAGS += -g
debug: all

release: clean
release: CXXFLAGS += -O2
debug: CFLAGS += -O2
release: all

all: protocol
all: $(OBJ)
all:
	$(CXX) $(CXXFLAGS) $(COBJ) $(OBJ) -o $(TARGET) $(LDFLAGS)
