#!/bin/bash
# Resume the 350 K glycine run (restarts production from the checkpoint),
# then run the solute-only analysis on the same trajectory.
source ~/miniforge3/etc/profile.d/conda.sh && conda activate squip
cd /home/piotr/projects/SQUIP
RUN=running/runs/glycine_amber99sb_tip4pew_350K
python running/pipeline.py --temperature 350 >> running/runs/glycine_350K.log 2>&1 || { echo "all-atom run FAILED $(date)" > running/runs/glycine_350K.status; exit 1; }
rm -rf $RUN/07_analyze_results_all && cp -r $RUN/07_analyze_results $RUN/07_analyze_results_all
python running/pipeline.py --temperature 350 --selection "moltype Protein*" > running/runs/glycine_350K_solute.log 2>&1 || { echo "solute analysis FAILED $(date)" > running/runs/glycine_350K.status; exit 1; }
echo "DONE $(date)" > running/runs/glycine_350K.status
