#!/bin/bash -l
# This serial script links the files shared between the steps. Links may point
# to files that do not exist yet; they are produced when the steps are run.
set -e
cd "$(dirname "$0")"

echo "Linking pseudopotential and charge densities for the NSCF steps"
for directory in 2-qe-wfn 3-qe-wfnq 4-qe-wfn-bandstructure; do
  echo " Working on directory $directory"
  mkdir -p $directory/Si.save
  ln -sf ../../1-qe-scf/Si.save/charge-density.dat $directory/Si.save/
  ln -sf ../../1-qe-scf/Si.save/data-file.xml $directory/Si.save/
  ln -sf ../../1-qe-scf/Si.save/data-file-schema.xml $directory/Si.save/
  ln -sf ../1-qe-scf/Si.UPF $directory/
done

echo " Working on directory 5-bgw-epsilon"
ln -sf ../2-qe-wfn/WFN 5-bgw-epsilon/WFN
ln -sf ../3-qe-wfnq/WFN 5-bgw-epsilon/WFNq

echo " Working on directory 6-bgw-sigma"
ln -sf ../2-qe-wfn/RHO 6-bgw-sigma/RHO
ln -sf ../2-qe-wfn/WFN 6-bgw-sigma/WFN_inner
ln -sf ../2-qe-wfn/vxc.dat 6-bgw-sigma/vxc.dat
ln -sf ../5-bgw-epsilon/epsmat.h5 6-bgw-sigma/epsmat.h5
ln -sf ../5-bgw-epsilon/eps0mat.h5 6-bgw-sigma/eps0mat.h5

echo " Working on directory 7-bgw-inteqp"
ln -sf ../2-qe-wfn/WFN 7-bgw-inteqp/WFN_co
ln -sf ../4-qe-wfn-bandstructure/WFN 7-bgw-inteqp/WFN_fi
ln -sf ../6-bgw-sigma/eqp1.dat 7-bgw-inteqp/eqp_co.dat

echo "Done!"
