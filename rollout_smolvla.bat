@echo off
lerobot-rollout ^
  --strategy.type=base ^
  --inference.type=rtc ^
  --policy.path=outputs\train\smolvla_three_objects\checkpoints\%2\pretrained_model ^
  --device=cuda ^
  --policy.num_steps=5 ^
  --robot.type=so101_follower ^
  --robot.port=COM17 ^
  --robot.id=black_follower ^
  --robot.cameras="{ wrist: {type: opencv, index_or_path: 2, width: 640, height: 480, fps: 30, fourcc: MJPG}, front: {type: opencv, index_or_path: 0, width: 640, height: 480, fps: 30, fourcc: MJPG}}" ^
  --rename_map="{observation.images.front: observation.images.camera1, observation.images.wrist: observation.images.camera2}" ^
  --task="%~1" ^
  --duration=40