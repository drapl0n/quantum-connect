# Compiler and flags
CXX = g++
CXXFLAGS = -std=c++11 -pthread
LDFLAGS = -loqs -lcrypto -lssl

# Source files located in src/
SRC_DIR = src
SRC_SERVER = $(SRC_DIR)/server.cc $(SRC_DIR)/network.cc $(SRC_DIR)/crypto.cc
SRC_CLIENT = $(SRC_DIR)/client.cc $(SRC_DIR)/network.cc $(SRC_DIR)/crypto.cc

# Output files
OUT_SERVER = server
OUT_CLIENT = client

# Targets
all: $(OUT_SERVER) $(OUT_CLIENT)

$(OUT_SERVER): $(SRC_SERVER)
	$(CXX) $(CXXFLAGS) -o $@ $^ $(LDFLAGS)

$(OUT_CLIENT): $(SRC_CLIENT)
	$(CXX) $(CXXFLAGS) -o $@ $^ $(LDFLAGS)

# Clean up
clean:
	rm -f $(OUT_SERVER) $(OUT_CLIENT)

.PHONY: all clean

