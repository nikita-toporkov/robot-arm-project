@echo off
set DS=three_objects_cup_20261208_150542
lerobot-record ^
  --robot.type=so101_follower ^
  --robot.port=COM17 ^
  --robot.id=black_follower ^
  --robot.cameras="{ wrist: {type: opencv, index_or_path: 2, width: 640, height: 480, fps: 30, fourcc: MJPG}, front: {type: opencv, index_or_path: 0, width: 640, height: 480, fps: 30, fourcc: MJPG}}" ^
  --teleop.type=so101_leader ^
  --teleop.port=COM16 ^
  --teleop.id=my_awesome_leader_arm ^
  --display_data=true ^
  --dataset.repo_id=topor/%DS% ^
  --dataset.root=%USERPROFILE%\.cache\huggingface\lerobot\topor\%DS% ^
  --dataset.single_task="%~1" ^
  --dataset.num_episodes=%2 ^
  --dataset.episode_time_s=30 ^
  --dataset.reset_time_s=20 ^
  --dataset.push_to_hub=false ^
  --resume=true