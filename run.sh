#!/bin/bash
#SBATCH --ntasks=8                # Number of tasks (see below)
#SBATCH --cpus-per-task=8        # Number of CPU cores per task
#SBATCH --nodes=1                 # Ensure that all cores are on one machine
#SBATCH --time 3-00:00:00            # Runtime in D-HH:MM
#SBATCH --partition=h100-ferranti # Partition to submit to
#SBATCH --gres=gpu:1              # optionally type and number of gpus
#SBATCH --mem=80G                 # Memory pool for all cores (see also --mem-per-cpu)
#SBATCH --output=logs/struct_%j.out  # File to which STDOUT will be written
#SBATCH --error=logs/struct_%j.err   # File to which STDERR will be written
#SBATCH --mail-type=FAIL           # Type of email notification- BEGIN,END,FAIL,ALL
#SBATCH --mail-user=batuozcom@gmail.com # Email to which notifications will be sent

# Add current directory to PYTHONPATH
export PYTHONPATH=$(pwd):$PYTHONPATH

# Structuralization
# python3 scripts/ot_structuralization.py \
#     --source_root "/home/ponsmoll/pba103/data/splats" \
#     --save_root "../data/human" \
#     --txt_file "../data/human/train.txt" \
#     --num_workers 32 \
#     --start_idx 0 \
#     --end_idx 20000 \
#     --max_sh_degree 0
#     # --visuzalize_mapping

# python3 scripts/ot_structuralization.py \
#     --source_root "/home/ponsmoll/pba103/data/splats" \
#     --save_root "../data/human_r=5" \
#     --txt_file "../data/human_r=5/train.txt" \
#     --num_workers 32 \
#     --start_idx 0 \
#     --end_idx 20000 \
#     --max_sh_degree 0

# python3 scripts/ot_structuralization.py \
#     --source_root "/home/ponsmoll/pba103/data/splats" \
#     --save_root "../data/human_r=1" \
#     --txt_file "../data/human_r=1/train.txt" \
#     --num_workers 32 \
#     --start_idx 0 \
#     --end_idx 20000 \
#     --max_sh_degree 0


# python3 scripts/ot_structuralization.py \
#     --source_root "/home/ponsmoll/pba103/data/splats" \
#     --save_root "../data/human_up" \
#     --txt_file "../data/human_up/train.txt" \
#     --num_workers 8 \
#     --start_idx 0 \
#     --end_idx 20000 \
#     --max_sh_degree 0
#     # --visuzalize_mapping

# python3 scripts/ot_structuralization.py \
#     --source_root "/home/ponsmoll/pba103/data/splats" \
#     --save_root "../data/human_r=5_up" \
#     --txt_file "../data/human_r=5_up/train.txt" \
#     --num_workers 8 \
#     --start_idx 0 \
#     --end_idx 20000 \
#     --max_sh_degree 0

# python3 scripts/ot_structuralization.py \
#     --source_root "/home/ponsmoll/pba103/data/splats" \
#     --save_root "../data/human_r=1_up" \
#     --txt_file "../data/human_r=1_up/train.txt" \
#     --num_workers 8 \
#     --start_idx 0 \
#     --end_idx 15314 \
#     --max_sh_degree 0



python3 scripts/ot_structuralization.py \
    --source_root "/home/ponsmoll/pba103/data/splats" \
    --save_root "../data/human_r=5_64" \
    --txt_file "../data/human_r=5/train.txt" \
    --num_workers 1 \
    --start_idx 10000 \
    --end_idx 20000 \
    --max_sh_degree 0 \
    --bound 0.5 \
    --num_pts_each_axis 64


# OLD CODE
# Structuralization THUMAN2.1
# python3 scripts/ot_structuralization.py \
#     --source_root "../../data/THuman2.1/pa_120_r=1" \
#     --save_root "../data/thuman2.1_r=1" \
#     --txt_file "../data/thuman2.1/thuman2.1_train.txt" \
#     --start_idx 0 \
#     --end_idx 2445 \
#     --num_workers 8 \
#     --max_sh_degree 0 
#     # --visuzalize_mapping

# Calculate mean/std
# python3 scripts/calculate_mean_std.py \
#     --volume_dir "../data/thuman2.1/volume"



