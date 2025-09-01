#!/bin/bash
#PJM -N pmd
#PJM -L "rscgrp=fx-debug"
#PJM -L "node=1"
#PJM --mpi "proc=8"
#PJM --mpi "rank-map-bynode"
#PJM -L "elapse=1:00:00"
#PJM -j
#PJM -X
#PJM -S
#------------------------------------------------------
# Usage:
#   $ pjsub batch.pmd.sh
# Show status:
#   $ pjstat
# Kill job
#   $ pjdel #######
#------------------------------------------------------
pmd=$HOME/src/nap/pmd/pmd

export OMP_NUM_THREADS=1
export PARALLEL=1

mpiexec --stdout out.pmd --stderr err.pmd $pmd
for d in dump_[0-9]*; do echo $d ; gzip $d; done
