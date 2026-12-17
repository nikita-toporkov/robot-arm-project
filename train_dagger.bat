@echo off
REM Fine-tune the 090000 SmolVLA checkpoint on the merged DAgger dataset.
REM Usage: train_dagger.bat <round> <steps>
REM   e.g. train_dagger.bat r1 10000
REM Output: outputs\train\smolvla_dagger_<round>\checkpoints\<step>\pretrained_model

set CKPT=outputs\train\smolvla_three_objects\checkpoints\090000\pretrained_model
set DS=three_objects_dagger_%1

if not exist "%CKPT%\config.json" (
  echo Checkpoint not found: %CKPT%
  exit /b 1
)

lerobot-train ^
  --policy.path=%CKPT% ^
  --dataset.repo_id=topor/%DS% ^
  --dataset.root=%USERPROFILE%\.cache\huggingface\lerobot\topor\%DS% ^
  --rename_map="{observation.images.front: observation.images.camera1, observation.images.wrist: observation.images.camera2}" ^
  --policy.empty_cameras=1 ^
  --policy.device=cuda ^
  --policy.push_to_hub=false ^
  --batch_size=8 ^
  --output_dir=outputs\train\smolvla_dagger_%1 ^
  --job_name=smolvla_dagger_%1 ^
  --steps=%2 ^
  --log_freq=50 ^
  --save_freq=5000
