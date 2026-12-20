################################
###      Configuration       ###
################################
CC = gcc
# define params (-Wall: show warnings, -g: add debug info, -I : Add a search directory for header)                       
# compile params
ROOT_DIR := $(CURDIR)
CFLAGS = -Wall -O2 -fPIC \
	-I$(ROOT_DIR)/include \
	-I$(ROOT_DIR)/apps/dic/include \
	-I$(ROOT_DIR)/tool/math/include \
	-I$(ROOT_DIR)/tool/interp/include

BUILD_DIR            	=      build

# depends on OS type
ifeq ($(OS),Windows_NT)
	EXT					= .dll
	MKDIR 				= if not exist $(BUILD_DIR) mkdir $(BUILD_DIR)
	RM 					= if exist $(BUILD_DIR) del /f /q $(BUILD_DIR)\*$(EXT)
    OUTPUT_PSO 			= pso$(EXT)
    LDFLAGS    			= -lm -shared -Wl,--export-all-symbols
else
	EXT 				= .so
    MKDIR 				= mkdir -p $(BUILD_DIR)
    RM 					= rm -f $(BUILD_DIR)/*$(EXT)
    OUTPUT_PSO 			= pso$(EXT)
    LDFLAGS    			= -lm -shared
endif

################################
###         Source           ###
################################
# note: SRCS_PSO & HEADERS_PSO aim to add dependency, NOT indicate header path!
SRCS_PSO             =      $(wildcard core/*.c) \
							$(wildcard apps/dic/cost_function/*.c) \
							$(wildcard apps/dic/*.c) \
							$(wildcard tool/*.c) \
							$(wildcard tool/math/*.c) \
							$(wildcard tool/interp/*.c)

HEADERS_PSO          =      $(wildcard include/*.h) \
							$(wildcard apps/dic/include/*.h) \
							$(wildcard tool/math/include/*.h) \
							$(wildcard tool/interp/include/*.h)

################################
###         Target           ###
################################
TARGET_PSO           =      $(BUILD_DIR)/$(OUTPUT_PSO)

################################
###          Rules           ###
################################
.DEFAULT_GOAL := all

.PHONY: check
check:
	@echo $(SRCS_PSO) $(HEADERS_PSO)

.PHONY: all
all: $(TARGET_PSO)

$(BUILD_DIR):
	@$(MKDIR)

$(TARGET_PSO): $(SRCS_PSO) $(HEADERS_PSO) | $(BUILD_DIR)
	$(CC) $(CFLAGS) $(SRCS_PSO) -o $(TARGET_PSO) $(LDFLAGS)

.PHONY: clean
clean:
	@$(RM)
