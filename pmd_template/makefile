.phony: clean veryclean save plot_erg

clean:
	rm -f dump_[0-9]* pmd_[0-9]*

veryclean: clean
	rm -f out.* {erg,frc,strs}.pmd

run:
	OMP_NUM_THREADS=4 pmd | tee out.pmd

resdir := result_$(shell date "+%y%m%d_%H%M")
save:
	mkdir -p $(resdir)
	cp in.* out.* pmdini pmdfin dump_* $(resdir)/
