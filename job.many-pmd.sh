#!/bin/bash
#PJM -N many-pmd
#PJM -L "rscgrp=fx-middle"
#PJM -L "node=96"
#PJM --mpi "proc=96"
#PJM --mpi "rank-map-bynode"
#PJM -L "elapse=0:10:00"
#PJM -o out.many-pmd
#PJM -j
#PJM -X
#PJM -S
#------------------------------------------------------
# Usage:
#   $ pjsub batch.many-pmd.sh
#------------------------------------------------------

#vasp=$HOME/bin/vasp541fx
pmd=$HOME/src/nap/pmd/pmd

export OMP_NUM_THREADS=1
export PARALLEL=1

#mpiexec $vasp

npara=1
#nnode=`cat $PJM_O_NODEINF | wc -l`
nnode=96
ncore_per_node=1
totalproc=`expr $nnode \* $ncore_per_node`
njobs=`expr $totalproc / $npara`
echo 'npara = ' $npara
echo 'nnode = ' $nnode
echo 'ncore_per_node = ' $ncore_per_node
echo 'totalproc = ' $totalproc
echo 'njobs = ' $njobs

echo "starts at `date`"

rm -f rank*

for i in `seq 0 $(expr $totalproc - 1)`
do
    inode=`expr $i / $ncore_per_node`
    ijob=`expr $i / $npara`
    echo "(${inode})" >> rank$ijob
done

#exit 0

cwd=`pwd`
n=0

for d in `cat out.undone`
do
    mkdir -p $d/pmd
    cp $d/pos $d/pmd/pmd0000
    cp in.*NN in.pmd $d/pmd/
    cd $d/pmd/
    rest=`expr $n % $njobs`
    mpiexec --vcoordfile ${cwd}/rank$rest -n $npara --std out.pmd $pmd &
    echo `pwd`
    cd $cwd
    n=`expr $n + 1`
    if test `expr $n % $njobs` -eq 0; then
        wait
        n=0
    fi
done
wait

echo "ends at `date`"
