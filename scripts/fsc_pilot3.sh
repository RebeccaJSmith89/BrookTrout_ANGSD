#!/bin/bash
#SBATCH --job-name="FSC_pilot3_RS"
#SBATCH --output=fscRun_%j.out   ### File in which to store job output
#SBATCH --time=8-00:00:00           ### Wall clock time limit in Days-HH:MM:SS e.g., 1-00:00:00
#SBATCH --export=ALL
#SBATCH --nodes=1                 ### Node count required for the job
#SBATCH --ntasks-per-node=1       ### Number of tasks to be launched per Node (can be increased to 5 for java or 10)
#SBATCH --mem=4G                 ### 32G for next gen?
#SBATCH --cpus-per-task=8

for i in {1..10}
do
date
mkdir pilot3_$i
cp BT.tpl BT.est pilot3_$i"/"
cp *.obs pilot3_$i"/"
cd pilot3_$i
../fsc28 -t BT.tpl -e BT.est -m -M -n10000 -L50 -q -y4 -c8 -B16
cd ..
done

date

