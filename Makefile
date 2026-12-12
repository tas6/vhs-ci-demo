demo:
	mkdir -p docs
	rm -f todo.txt
	PATH=$(CURDIR):$$PATH XDG_CACHE_HOME=$(CURDIR)/.cache vhs demo.tape
