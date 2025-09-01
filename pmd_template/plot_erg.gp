n = system("grep 'total atoms' out.pmd | awk '{print $6}'")
e = system("grep 'Potential' out.pmd | head -1 | awk '{print $3}'")
print 'n,e=',n,e
set xl 'MD step'
set yl 'E - Epot0 (eV/atom)'
plot 'out.erg' us 1:(($3-e)/n) w l t 'total', \
     '' us 1:($4/n) w l t 'kinetic', \
     '' us 1:(($5-e)/n) w l t 'potential'
