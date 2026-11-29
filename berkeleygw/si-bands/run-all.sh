#!/bin/bash
set -e
# TODO: implement WAIT_FOR_COMPLETION for when the jobs are submitted via PBS
# See: deepmd/train_mlff_qe-cp-traj/run.sh

export OMP_NUM_THREADS=1
cd "$(dirname "$0")"

bash link_files.sh

module load espresso

echo "<>------------------------ 1. QE SCF calculation ----------------------<>"
(cd 1-qe-scf && bash 1-calculate_scf.run)

echo "<>------------------------- 2. QE mean-field WFN ----------------------<>"
(cd 2-qe-wfn && bash 1-calculate_wfn.run && bash 2-convert_wfn.run)

echo "<>------------------------ 3. QE mean-field WFNq ----------------------<>"
(cd 3-qe-wfnq && bash 1-calculate_wfn.run && bash 2-convert_wfn.run)

echo "<>-------------------- 4. QE mean-field bandstructure -----------------<>"
(cd 4-qe-wfn-bandstructure && bash 1-calculate_wfn.run && bash 2-convert_wfn.run)

module load berkeleygw

echo "<>---------------------- 5. BGW Epsilon calculation -------------------<>"
(cd 5-bgw-epsilon && bash 1-run_epsilon.run)

echo "<>----------------------- 6. BGW Sigma calculation --------------------<>"
(cd 6-bgw-sigma && bash 1-run_sigma.run)

echo "<>------------------ 7. BGW bandstructure using inteqp ----------------<>"
(cd 7-bgw-inteqp && bash 1-run_inteqp.run)
