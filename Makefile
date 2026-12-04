TARGET := FUCHIBOL_V16
APPID := FUCHI0016
BUILD := build
SOURCES := source/main.c source/platform/ps3_input.c source/platform/rsx_backend.c source/engine/math3d.c source/engine/renderer_sw.c source/game/scene.c source/game/match.c
OBJECTS := $(addprefix $(BUILD)/,$(SOURCES:.c=.o))
PPU_CC ?= ppu-gcc
HOST_CC ?= gcc
CC := $(PPU_CC)
CFLAGS += -O2 -Wall -Wextra -Iinclude -I$(PSL1GHT)/ppu/include
LDFLAGS += -Wl,-Map,$(TARGET).map
.PHONY: all clean check-env host-test eboot package-layout
all: check-env $(TARGET).elf

# Produces a fake-SELF homebrew EBOOT using PSL1GHT fself. Requires a real PPU toolchain.
FSELF ?= fself
EBOOT := $(BUILD)/PS3_GAME/USRDIR/EBOOT.BIN
eboot: check-env $(TARGET).elf
	@mkdir -p $(dir $(EBOOT))
	$(FSELF) $(TARGET).elf $(EBOOT)

# Folder layout for later transfer to a PS3; does not create a PKG.
package-layout: eboot
	@mkdir -p $(BUILD)/PS3_GAME
	@cp $(EBOOT) $(BUILD)/PS3_GAME/USRDIR/EBOOT.BIN
check-env:
	@test -n "$(PSL1GHT)" || (echo 'Configure PSL1GHT'; exit 1)
	@test -n "$(PPU_CC)" || (echo 'Configure PPU_CC'; exit 1)
$(TARGET).elf: $(OBJECTS)
	$(CC) $(OBJECTS) $(LDFLAGS) -o $@ -lrsx -lgcm_sys -lio -lsysutil
$(BUILD)/%.o: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@
clean:
	rm -rf $(BUILD) $(TARGET).elf $(TARGET).map

host-test:
	$(HOST_CC) -O2 -Wall -Wextra -Iinclude tests/test_math3d.c source/engine/math3d.c -lm -o /tmp/fuchibol_math_test
	/tmp/fuchibol_math_test
	$(HOST_CC) -O2 -Wall -Wextra -Iinclude tests/test_renderer_sw.c source/engine/renderer_sw.c source/engine/math3d.c source/game/scene.c -lm -o /tmp/fuchibol_renderer_test
	/tmp/fuchibol_renderer_test
	$(HOST_CC) -O2 -Wall -Wextra -Iinclude tests/test_renderer_match.c source/engine/renderer_sw.c source/engine/math3d.c source/game/scene.c source/game/match.c -lm -o /tmp/fuchibol_match_render_test
	/tmp/fuchibol_match_render_test
