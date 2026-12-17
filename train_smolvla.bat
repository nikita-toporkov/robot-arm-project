@echo off
set DS=three_objects_cup_20261208_150542
lerobot-train ^
  --policy.path=models\smolvla_base ^
  --dataset.repo_id=topor/%DS% ^
  --dataset.root=%USERPROFILE%\.cache\huggingface\lerobot\topor\%DS% ^
  --rename_map="{observation.images.front: observation.images.camera1, observation.images.wrist: observation.images.camera2}" ^
  --policy.empty_cameras=1 ^
  --policy.device=cuda ^
  --policy.push_to_hub=false ^
  --batch_size=8 ^
  --output_dir=outputs\train\%1 ^
  --job_name=%1 ^
  --steps=%2 ^
  --log_freq=50 ^
  --save_freq=5000