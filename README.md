# SO-101 robot arm: SmolVLA pick-and-place

Scripts for recording demonstrations, training a SmolVLA policy, and running it on an SO-101 arm.
The task is putting one of three objects (black tape, green tape, yellow kinder egg) in a cup.
Also includes DAgger correction rounds and the internship report.

## Setup

- **Hardware:** SO-101 follower (`COM17`, id `black_follower`), SO-101 leader (`COM16`, id `my_awesome_leader_arm`),
  wrist camera (OpenCV index 2) and front camera (OpenCV index 0), both 640x480 @ 30 fps MJPG.
- **Software:** [LeRobot](https://github.com/huggingface/lerobot) at commit `56d1c5b18` (0.7.1), installed editable
  into a conda env called `lerobot`:

  ```
  git clone https://github.com/huggingface/lerobot.git
  cd lerobot
  git checkout 56d1c5b18
  pip install -e ".[smolvla,feetech]"
  ```

- **Base model:** download `lerobot/smolvla_base` from Hugging Face into `models\smolvla_base\`.

Run every script from this folder with the `lerobot` env active. `models/` and `outputs/` stay local and are ignored by git.
Datasets live in `%USERPROFILE%\.cache\huggingface\lerobot\topor\`.

## Scripts

| Script | Purpose |
|---|---|
| `test_cams.py` | Check that both cameras open and reach 30 fps |
| `record.bat "<task>" <episodes>` | Record teleoperated demos into `three_objects_cup_20261208_150542` |
| `train_smolvla.bat <job_name> <steps>` | Fine-tune `smolvla_base` on the demo dataset |
| `rollout_smolvla.bat "<task>" <step>` | Run a trained checkpoint (e.g. `090000`) on the robot |
| `dagger_collect.bat <name> "<task>" <n>` | Collect `n` human corrections while the policy runs (Space = pause, Tab = correct) |
| `dagger_prepare.bat <round> <name...>` | Strip the `intervention` column, check features and merge with the demo dataset |
| `check_features.py <base_root> <root...>` | Check that datasets have matching features and tasks before merging |
| `train_dagger.bat <round> <steps>` | Fine-tune the `090000` checkpoint on the merged DAgger dataset |

## Report

`report/` holds the internship report (PDF and DOCX) and the figures and screenshots it uses.
