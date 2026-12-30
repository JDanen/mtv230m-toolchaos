set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR mcs51)

# # Programs and other tools
find_program(SDCC "sdcc") # compiler
find_program(UCSIM_51 "ucsim_51") # simulator
find_program(SDCDB "sdcdb") # debugger
find_program(SDAS "sdas") # assembler
find_program(SDLD "sdld") # linkage editor

set(CMAKE_C_COMPILER ${SDCC} CACHE STRING "" FORCE)
set(CMAKE_ASM_COMPILER ${SDAS} CACHE STRING "" FORCE)

# # Hardware-related constraints
set(CPU_FREQ_HZ "12000000") # CPU clock. Use this to define F_CPU macro

set(IRAM_SIZE "256" CACHE INTERNAL) # Sum total of directly and indirectly addressable RAM, same as 8052

set(XRAM_SIZE "768" CACHE INTERNAL) # The MTV230M has 768 B of AUXRAM,
set(XRAM_LOCATION "0x800" CACHE INTERNAL) # which starts at 0x800

# # Non-changing compiler/linker flags
set(FLAG_CPU_TYPE "-m${CMAKE_SYSTEM_PROCESSOR}")
set(FLAG_IRAM_SIZE "--iram-size ${IRAM_SIZE}")
set(FLAG_XRAM_SIZE "--xram-size ${XRAM_SIZE}")
set(FLAG_XRAM_LOC "--xram-loc ${XRAM_LOCATION}")

# these should, in theory, be the same for any build type you could care about
set(CMAKE_C_FLAGS_INIT "${FLAG_CPU_TYPE} ${FLAG_IRAM_SIZE} ${FLAG_XRAM_SIZE} ${FLAG_XRAM_LOC}")

# config-specific flags, in theory, will be concatted to CMAKE_C_FLAGS
# debug-specific flags
set(CMAKE_C_FLAGS_DEBUG_INIT "--debug")
# release-specific flags
set(CMAKE_C_FLAGS_RELEASE_INIT "") #probably some sort of optimization, idk

# # Non-changing debugger flags
set(FLAG_SIM_CPU_TYPE "-cpu C51")   # used by the simulator, CMOS version of 8051
set(FLAG_SIM_CPU_FREQ "-X ${CPU_FREQ_HZ}")
set(SDCDB_DEFAULT_FLAGS "${FLAG_SIM_CPU_TYPE} ${FLAG_SIM_CPU_FREQ}")





