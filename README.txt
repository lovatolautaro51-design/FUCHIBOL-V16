FUCHIBOL V16 — PS3 NATIVO — INCREMENTO MATCHPLAY

Este paquete continúa la base nativa C de V15 recuperada, manteniéndola separada de FUCHIBOL Mobile. Conserva los módulos de plataforma, math3d, geometría, datos y estructura PS3. Se agrega el incremento de lógica de partido V16.

Implementado y probado en host:
- 22 jugadores con posiciones iniciales.
- Movimiento del usuario, sprint y orientación.
- Posesión, pase, tiro, pelota con gravedad/rebote.
- IA simple de apoyo/pressing y disputa de balón.
- Gol, marcador, reinicio y límites de campo.
- Pausa START por pulsación, sin alternancia repetida al mantener.

Prueba local: ver tests/test_matchplay.c y docs/ESTADO_V16_INCREMENTO_MATCHPLAY.txt.

IMPORTANTE: este no es un juego completo ni un PKG/EBOOT. El envío de geometría RSX sigue pendiente en rsx_backend_draw_mesh; el renderer no dibuja todavía los jugadores/cancha. No se compiló para PS3 ni se probó en RPCS3/PS3 HEN porque falta el toolchain PSL1GHT/PPU en este entorno.

Latest increment: FUCHIBOL_V16_PS3_FRAMEBUFFER_RENDER_INCREMENT.zip
Adds a CPU triangle rasterizer with depth buffer and uses it to draw the match
mesh into the PS3 framebuffer before GCM flip. This is a visible software
rendering path, not RSX shader acceleration. Host tests cover triangle pixels
and the full match scene. PS3 PPU/PSL1GHT compilation and console testing remain
required before claiming a working PS3 build.


EBOOT BUILD PREPARATION (incremento 04-12-2026)
------------------------------------------------
The Makefile now has `make eboot` and `make package-layout` targets.
`make eboot` compiles the PPU ELF and runs PSL1GHT `fself` to produce a
homebrew fake-SELF at build/PS3_GAME/USRDIR/EBOOT.BIN. `package-layout`
creates that folder layout for later testing/packaging; it does NOT create
a PKG, and it does not mean the game is complete.

Required environment: installed ps3dev/ps3toolchain + PSL1GHT, PPU compiler
(`ppu-gcc`), PS3 libraries and `fself` available in PATH. Example setup on a
Linux build machine (adjust paths to the installed SDK):
  export PS3DEV=/usr/local/ps3dev
  export PSL1GHT=/usr/local/ps3dev/psl1ght
  export PATH=$PS3DEV/bin:$PS3DEV/ppu/bin:$PATH
  export PPU_CC=ppu-gcc
  make clean
  make eboot

The current working environment has no verified PPU/PSL1GHT toolchain, so no
EBOOT.BIN has been compiled here. This target is build-ready scaffolding, not
a claimed executable. The EBOOT will need PS3/HEN or emulator testing.
APPID is set to FUCHI0016 (9 characters) for future SFO/package metadata.
