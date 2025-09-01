#...DF-maching mode
python ~/src/nap/nappy/rdf.py -d 0.05 -r 5.0 --gsmear=2 --skip=50 --specorder=Li,La,Nb,O -o data.ref.rdf POSCAR_* 
python ~/src/nap/nappy/adf.py --gsmear=2 --triplets=La-O-O,Nb-O-O,O-Nb-Nb --skip=50 -o data.ref.adf POSCAR_*
python ~/src/nap/nappy/vol_lat.py --prefix data.ref --skip=50 POSCAR_*

#...Any-target mode
# python ~/src/nap/nappy/rdf.py -d 0.05 -r 5.0 --gsmear=2 --skip=80 --specorder=Li,La,Nb,O --pairs=Li-O,La-O,Nb-O --out4fp -o data.ref.rdf POSCAR_* 
# python ~/src/nap/nappy/adf.py --gsmear=2 --triplets=La-O-O,Nb-O-O,O-Nb-Nb --skip=80 --out4fp -o data.ref.adf POSCAR_*
# python ~/src/nap/nappy/vol_lat.py --prefix data.ref --skip=80 --out4fp POSCAR_*
