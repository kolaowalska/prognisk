# rule generators.
#
# every task produces exactly one binary under $(BUILD)/, mirroring its source
# path, so the source tree never collects artifacts again. each generator
# registers two phony targets: <id> builds it, run-<id> builds and runs it with
# the working directory set to the source dir — the bitmap tasks fopen relative
# paths, so that part is load-bearing.

TASKS :=
BINS  :=

ROOT   := $(abspath .)
LIBOBJ := $(BUILD)/$(LIBDIR)/asm64_io.o

# pick a compiler from a source file's suffix
cc_for = $(if $(filter %.cpp %.cc %.cxx,$(1)),$(CXX),$(CC))

# $(call reg,id,dir,bin)
define reg
TASKS += $(1)
BINS  += $(3)
$(1): $(3)
run-$(1): $(3)
	@cd $(2) && $$(ROOT)/$(3)
.PHONY: $(1) run-$(1)
endef

# order-only marker that creates an output directory. .PRECIOUS stops make from
# reaping it as an intermediate at the end of every run.
.PRECIOUS: $(BUILD)/%/.keep
$(BUILD)/%/.keep:
	@mkdir -p $(dir $@) && touch $@

$(LIBOBJ): $(LIBDIR)/asm64_io.asm | $(BUILD)/$(LIBDIR)/.keep
	$(NASM) -f elf64 -I $(LIBDIR)/ $< -o $@

# ---------------------------------------------------------------------------
# task — a directory holding one main.c/main.cpp plus the .asm implementing it
# $(call task,id,dir,bits[,extra flags])
# ---------------------------------------------------------------------------
define task
$(1)_ASM := $$(wildcard $(2)/*.asm)
$(1)_C   := $$(wildcard $(2)/main.c)
$(1)_CXX := $$(wildcard $(2)/*.cpp)
$(1)_OBJ := $$(patsubst $(2)/%.asm,$$(BUILD)/$(2)/%.o,$$($(1)_ASM)) \
            $$(patsubst $(2)/%.c,$$(BUILD)/$(2)/%.o,$$($(1)_C)) \
            $$(patsubst $(2)/%.cpp,$$(BUILD)/$(2)/%.o,$$($(1)_CXX))
$(1)_BIN := $$(BUILD)/$(2)/$(1)

$$(BUILD)/$(2)/%.o: $(2)/%.asm | $$(BUILD)/$(2)/.keep
	$$(NASM) -f elf$(3) -I $$(LIBDIR)/ $$< -o $$@

$$(BUILD)/$(2)/%.o: $(2)/%.c | $$(BUILD)/$(2)/.keep
	$$(CC) $$(M$(3)) $$(CFLAGS) $(4) -c $$< -o $$@

$$(BUILD)/$(2)/%.o: $(2)/%.cpp | $$(BUILD)/$(2)/.keep
	$$(CXX) $$(M$(3)) $$(CXXFLAGS) $(4) -c $$< -o $$@

$$($(1)_BIN): $$($(1)_OBJ)
	$$(if $$($(1)_CXX),$$(CXX),$$(CC)) $$(M$(3)) $$(LDFLAGS) $$^ -o $$@

$$(eval $$(call reg,$(1),$(2),$$($(1)_BIN)))
endef

# ---------------------------------------------------------------------------
# asmprog — a standalone .asm program sharing a directory with its siblings.
# mode "ld"  links bare with ld (the program defines _start and uses raw syscalls)
# mode "lib" links against asm64_io through gcc (the program defines MAIN)
# $(call asmprog,id,dir,mode)
# ---------------------------------------------------------------------------
define asmprog
$(1)_BIN := $$(BUILD)/$(2)/$(1)

$$(BUILD)/$(2)/$(1).o: $(2)/$(1).asm | $$(BUILD)/$(2)/.keep
	$$(NASM) -f elf64 -I $$(LIBDIR)/ $$< -o $$@

ifeq ($(3),ld)
$$($(1)_BIN): $$(BUILD)/$(2)/$(1).o
	$$(LD) -m elf_x86_64 $$< -o $$@
else
$$($(1)_BIN): $$(BUILD)/$(2)/$(1).o $$(LIBOBJ)
	$$(CC) $$(M64) $$(LDFLAGS) $$^ -o $$@
endif

$$(eval $$(call reg,$(1),$(2),$$($(1)_BIN)))
endef

# ---------------------------------------------------------------------------
# prog — a self-contained single-file c or c++ program
# $(call prog,id,dir,source,bits[,extra flags])
# ---------------------------------------------------------------------------
define prog
$(1)_BIN := $$(BUILD)/$(2)/$(1)

# compiles and links in one step, so it needs the link flags too
$$($(1)_BIN): $(2)/$(3) | $$(BUILD)/$(2)/.keep
	$$(call cc_for,$(3)) $$(M$(4)) $$(CFLAGS) $$(LDFLAGS) $(5) $$< -o $$@

$$(eval $$(call reg,$(1),$(2),$$($(1)_BIN)))
endef

# ---------------------------------------------------------------------------
# pair — one implementation file plus one driver, linked into a named binary.
# lets several interchangeable implementations of the same symbol coexist in a
# directory (11_simd/minmax) and several programs share one (materials/exam).
# $(call pair,id,dir,bits,impl,main[,extra flags])
# ---------------------------------------------------------------------------
define pair
$(1)_BIN  := $$(BUILD)/$(2)/$(1)
$(1)_IO   := $$(BUILD)/$(2)/$(1)-impl.o
$(1)_MO   := $$(BUILD)/$(2)/$(1)-main.o
$(1)_LINK := $$(call cc_for,$(4) $(5))

ifeq ($$(suffix $(4)),.asm)
$$($(1)_IO): $(2)/$(4) | $$(BUILD)/$(2)/.keep
	$$(NASM) -f elf$(3) -I $$(LIBDIR)/ $$< -o $$@
else
$$($(1)_IO): $(2)/$(4) | $$(BUILD)/$(2)/.keep
	$$(call cc_for,$(4)) $$(M$(3)) $$(CXXFLAGS) $(6) -c $$< -o $$@
endif

$$($(1)_MO): $(2)/$(5) | $$(BUILD)/$(2)/.keep
	$$(call cc_for,$(5)) $$(M$(3)) $$(CXXFLAGS) $(6) -c $$< -o $$@

$$($(1)_BIN): $$($(1)_MO) $$($(1)_IO)
	$$($(1)_LINK) $$(M$(3)) $$(LDFLAGS) $$^ -o $$@

$$(eval $$(call reg,$(1),$(2),$$($(1)_BIN)))
endef
