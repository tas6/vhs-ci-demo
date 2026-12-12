demo:
	mkdir -p docs
	rm -f todo.txt
	PATH=$(CURDIR):$$PATH XDG_CACHE_HOME=$(CURDIR)/.cache vhs demo.tape
	awk '/^──/ { last = buf; buf = ""; next } { buf = buf $$0 "\n" } END { printf "%s", last }' docs/frames.ascii > docs/golden.txt
