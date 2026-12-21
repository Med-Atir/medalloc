CC      := gcc
CFLAGS  := -std=c17 -Wall -Wextra -g -Iinclude
LDFLAGS :=
AR      := ar

BUILD := build
LIB   := $(BUILD)/libmedalloc.a

SRC := $(wildcard src/*.c)
OBJ := $(SRC:src/%.c=$(BUILD)/%.o)

# Only tests containing a main() are built
TEST_SRC := $(shell grep -lw main tests/*.c 2>/dev/null)
TESTS    := $(TEST_SRC:tests/%.c=$(BUILD)/%)

.PHONY: all test bench asan clean

all: $(LIB) $(TESTS)

$(BUILD):
	mkdir -p $@

$(BUILD)/%.o: src/%.c $(wildcard include/*.h) | $(BUILD)
	$(CC) $(CFLAGS) -c $< -o $@

$(LIB): $(OBJ)
	$(AR) rcs $@ $^

$(BUILD)/test_%: tests/test_%.c $(LIB)
	$(CC) $(CFLAGS) $< $(LIB) $(LDFLAGS) -o $@

test: all
	@if [ -z "$(TESTS)" ]; then echo "No tests written yet."; fi
	@for t in $(TESTS); do echo "== $$t"; ./$$t || exit 1; done

bench: all
	bash scripts/bench.sh

asan: clean
	$(MAKE) test CFLAGS="$(CFLAGS) -fsanitize=address,undefined" LDFLAGS="-fsanitize=address,undefined"

clean:
	rm -rf $(BUILD)
