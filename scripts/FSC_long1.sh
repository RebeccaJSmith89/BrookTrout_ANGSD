#!/bin/bash
#SBATCH --job-name=FSC_long1
#SBATCH --output=../logs/fsc_out/long1_%A_%a.out
#SBATCH --array=1-100%20
#SBATCH --time=6-00:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=4G

fscdir=/projects/eeb/Brook_Trout/RS_ANGSD/fastsimcoal
outdir=$fscdir/long1_runs
run=$outdir/run${SLURM_ARRAY_TASK_ID}

mkdir -p $run
cp $fscdir/BT.tpl $fscdir/BT.est $run/
ln -sf $fscdir/BT_jointMAFpop*.obs $run/
cd $run

awk -f $fscdir/check_mig.awk BT.tpl | sed -n '/Matrix 0/,/Matrix 1/p'
date
$fscdir/fsc28 -t BT.tpl -e BT.est -m -M -n200000 -L50 -q -y4 -c8 -B16
date
