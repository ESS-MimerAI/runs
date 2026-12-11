#!/bin/bash
# Solute clustering check on the eight dataset trajectories (point 6 first).
source ~/miniforge3/etc/profile.d/conda.sh && conda activate squip
cd /home/piotr/projects/SQUIP/running/runs
for r in p6_GG_amber99sb_350K_s20261306 p5_GG_amber99sb_300K_s20261305 p8_GG_charmm27_350K_s20261308 p7_GG_charmm27_300K_s20261307 p1_glycine_amber99sb_300K_s20261203 glycine_amber99sb_tip4pew_350K p3_glycine_charmm27_300K_s20261303 p4_glycine_charmm27_350K_s20261304; do
  python ../cluster_check.py $r >> cluster_check.log 2>&1 || echo "FAILED $r" >> cluster_check.log
done
echo "ALL DONE $(date '+%F %T')" >> cluster_check.log
