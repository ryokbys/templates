#!/bin/bash
#PJM -N TITLE
#PJM -L "rscgrp=fx-debug"
#PJM -L "node=1"
#PJM --mpi "proc=8"
#PJM --mpi "rank-map-bynode"
#PJM -L "elapse=0:05:00"
#PJM -j
#PJM -X
#PJM -S
#------------------------------------------------------
# Usage:
#   $ pjsub run.fx.sh
#------------------------------------------------------
vasp=$HOME/bin/vasp541fx

export OMP_NUM_THREADS=1
export PARALLEL=1

mpiexec --stdout out.vasp --stderr err.vasp $vasp 


