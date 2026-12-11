# lf is a single bash script, so there is nothing to compile.
# You can run ./lf as it is, or add this folder to your PATH.
#
# Optionally, link it into a folder that is already on your PATH:
#   make install                     ->  ~/.local/bin/lf
#   make install PREFIX=/usr/local   ->  /usr/local/bin/lf  (may need sudo)
#   make uninstall                   removes that link again

PREFIX ?= $(HOME)/.local
BINDIR ?= $(PREFIX)/bin

.PHONY: all executable install uninstall

all: executable
	@echo "Nothing to build: run ./lf directly, or 'make install' to link it into $(BINDIR)."

# Copying the folder between computers can lose the "executable" permission of the script. Put it back.
executable:
	@chmod +x "$(CURDIR)/lf"

# Only ever creates or replaces a link, so a different program called lf is never overwritten.
install: executable
	@mkdir -p "$(BINDIR)"
	@if [ -e "$(BINDIR)/lf" ] && [ ! -L "$(BINDIR)/lf" ]; then \
		echo "$(BINDIR)/lf already exists and is not a link. Not touching it."; exit 1; \
	fi
	@ln -sfn "$(CURDIR)/lf" "$(BINDIR)/lf"
	@echo "Linked $(BINDIR)/lf -> $(CURDIR)/lf"
	@case ":$$PATH:" in \
		*":$(BINDIR):"*|*":$(BINDIR)/:"*) \
			echo "$(BINDIR) is on your PATH: type 'lf' to run it." ;; \
		*) \
			echo ""; \
			echo "NOTE: $(BINDIR) is not on your PATH, so typing 'lf' will say 'command not found'."; \
			echo "To fix that, add this line to your ~/.bashrc and then open a new terminal:"; \
			echo ""; \
			echo '    export PATH="$(BINDIR):$$PATH"'; \
			echo "" ;; \
	esac

uninstall:
	@if [ -L "$(BINDIR)/lf" ]; then \
		rm "$(BINDIR)/lf" && echo "Removed $(BINDIR)/lf"; \
	else \
		echo "No link at $(BINDIR)/lf. Nothing to remove."; \
	fi
