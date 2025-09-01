.phony: clean veryclean keep

clean:
	rm -f in.vars.fitpot.[1-9]*

veryclean: clean
	rm -f out.*

resdir := result_$(shell date "+%y%m%d_%H%M")
keep:
	mkdir -p $(resdir)
	cp in.* out.* data.* $(resdir)/
