#!/bin/bash
# Re-analysis (stages 6-7 only) of the two older glycine/AMBER runs, then the follow-up plots.
source ~/miniforge3/etc/profile.d/conda.sh && conda activate squip
cd /home/piotr/projects/SQUIP
RUN=running/runs/$1
python running/reanalyse_point.py $RUN > $RUN.reanalysis.log 2>&1 || exit 1
F=DONE
python running/plot_species_cut.py $RUN >> $RUN.reanalysis.log 2>&1 || F=FAILED
python running/com_spectral_check.py $RUN >> $RUN.reanalysis.log 2>&1 || F=FAILED
echo "FOLLOWUP: $F $(date '+%F %T')" >> $RUN.reanalysis.status
