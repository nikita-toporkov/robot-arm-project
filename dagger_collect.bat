@echo off
REM DAgger correction collection (corrections-only mode).
REM Usage: dagger_collect.bat <name> "<task>" <num_corrections>
REM   e.g. dagger_collect.bat r1_black "Put the black tape in the cup" 15
REM Keys: Space = pause/resume policy, Tab = start/stop correction (only while paused),
REM       ESC = stop session. Do NOT press Enter (pushes the dataset to the Hub).
REM Re-running with the same <name> resumes the same dataset.

set CKPT=outputs\train\smolvla_three_objects\checkpoints\090000\pretrained_model
set NAME=rollout_dagger_%~1
set ROOT=%USERPROFILE%\.cache\huggingface\lerobot\topor\%NAME%

if not exist "%CKPT%\config.json" (
  echo Checkpoint not found: %CKPT%
  exit /b 1
)

set RESUME=false
if exist "%ROOT%\meta\info.json" set RESUME=true
echo Dataset: %ROOT%  (resume=%RESUME%)

lerobot-rollout ^
  --strategy.type=dagger ^
  --strategy.num_episodes=%3 ^
  --inference.type=rtc ^
  --policy.path=%CKPT% ^
  --device=cuda ^
  --policy.num_steps=5 ^
  --robot.type=so101_follower ^
  --robot.port=COM17 ^
  --robot.id=black_follower ^
  --robot.cameras="{ wrist: {type: opencv, index_or_path: 2, width: 640, height: 480, fps: 30, fourcc: MJPG}, front: {type: opencv, index_or_path: 0, width: 640, height: 480, fps: 30, fourcc: MJPG}}" ^
  --rename_map="{observation.images.front: observation.images.camera1, observation.images.wrist: observation.images.camera2}" ^
  --teleop.type=so101_leader ^
  --teleop.port=COM16 ^
  --teleop.id=my_awesome_leader_arm ^
  --dataset.repo_id=topor/%NAME% ^
  --dataset.root=%ROOT% ^
  --dataset.no_stamp=true ^
  --dataset.single_task="%~2" ^
  --dataset.push_to_hub=false ^
  --dataset.streaming_encoding=true ^
  --dataset.encoder_threads=2 ^
  --resume=%RESUME% ^
  --duration=0
