#!/bin/bash
#PJM -N fp_LZPO
#PJM -L "rscgrp=fx-debug"
#PJM -L "node=2"
#PJM --mpi "proc=64"
#PJM --mpi "rank-map-bynode"
#PJM -L "elapse=0:20:00"
#PJM -j
#PJM -X
#PJM -S
#------------------------------------------------------
# Usage:
#   $ pjsub batch.fitpot.sh
# Show status:
#   $ pjstat
# Kill job
#   $ pjdel #######
#------------------------------------------------------
fitpot=$HOME/src/nap/fitpot/fitpot

export OMP_NUM_THREADS=1
export PARALLEL=1

mpiexec --stdout out.fitpot --stderr err.fitpot $fitpot

grep 'iter,ftrn' out.fitpot > out.iter
grep 'ENERGY:' out.fitpot > out.energy
grep 'FORCE:' out.fitpot > out.force
grep 'STRESS:' out.fitpot > out.stress


