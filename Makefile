# Scaffold a new day from template/:  make new Y=2026 D=2
.PHONY: new

new:
	@test -n "$(Y)" -a -n "$(D)" || { echo "usage: make new Y=<year> D=<day>"; exit 1; }
	@dir=$(Y)/D$(D); \
	if [ -e $$dir ]; then echo "skip $$dir (exists)"; \
	else mkdir -p $$dir && cp -r template/. $$dir/ && echo "created $$dir"; fi
