"""Check that DAgger correction datasets can be merged into the base dataset.

Usage: python check_features.py <base_root> <other_root> [<other_root> ...]

Compares fps, robot_type and features (ignoring the DAgger `intervention` column and
video-encoder settings, exactly as `lerobot-edit-dataset merge` does) and flags any task
string not already present in the base dataset. Exits with code 1 on any mismatch.
"""

import sys
from pathlib import Path

from lerobot.datasets.dataset_metadata import LeRobotDatasetMetadata
from lerobot.datasets.feature_utils import features_equal_for_merge

IGNORED = {"intervention"}


def load(root: str) -> LeRobotDatasetMetadata:
    path = Path(root)
    return LeRobotDatasetMetadata(repo_id=f"local/{path.name}", root=path)


def main() -> int:
    if len(sys.argv) < 3:
        print(__doc__)
        return 2

    base = load(sys.argv[1])
    base_feats = {k: v for k, v in base.features.items() if k not in IGNORED}
    base_tasks = set(base.tasks.index)
    print(f"BASE {sys.argv[1]}: {base.total_episodes} episodes, tasks={sorted(base_tasks)}")

    ok = True
    for root in sys.argv[2:]:
        meta = load(root)
        feats = {k: v for k, v in meta.features.items() if k not in IGNORED}
        tasks = set(meta.tasks.index) if meta.tasks is not None else set()
        problems = []
        if meta.fps != base.fps:
            problems.append(f"fps {meta.fps} != {base.fps}")
        if meta.robot_type != base.robot_type:
            problems.append(f"robot_type {meta.robot_type} != {base.robot_type}")
        if not features_equal_for_merge(base_feats, feats):
            missing = set(base_feats) - set(feats)
            extra = set(feats) - set(base_feats)
            differing = [k for k in set(base_feats) & set(feats) if not features_equal_for_merge({k: base_feats[k]}, {k: feats[k]})]
            problems.append(f"features differ (missing={sorted(missing)}, extra={sorted(extra)}, differing={sorted(differing)})")
        new_tasks = tasks - base_tasks
        if new_tasks:
            problems.append(f"task not in base dataset (typo?): {sorted(new_tasks)}")
        if meta.total_episodes == 0:
            problems.append("no episodes")

        status = "OK" if not problems else "FAIL"
        print(f"{status} {root}: {meta.total_episodes} episodes, {meta.total_frames} frames")
        for p in problems:
            print(f"    - {p}")
        ok &= not problems

    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
