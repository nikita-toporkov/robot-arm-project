# Instructions for agents

This repo holds the owner's scripts, logs and report for an SO-101 robot arm trained with SmolVLA.
It is **not** the LeRobot codebase. See `README.md` for hardware, setup and what each script does.

## Layout and dependencies

- Scripts live at the repo root and are run from the root with the `lerobot` conda env active
  (`C:\Users\topor\miniforge3\envs\lerobot`). Relative paths such as `models\...`, `outputs\...` and
  `check_features.py` assume the working directory is the repo root.
- LeRobot is installed editable from `C:\Users\topor\lerobot` (commit `56d1c5b18`, version 0.7.1).
  Do not edit, move or commit anything in that folder. To check a LeRobot flag or behaviour, read
  its source there.
- Datasets live in `%USERPROFILE%\.cache\huggingface\lerobot\topor\`, outside the repo.
- `models\` (base model, 865 MB) and `outputs\` (training checkpoints, about 1 GB each) are local only and gitignored.

## Committing

1. Commit only when the owner asks, and push only when the owner asks.
2. Before committing, run `git status` and check that only intended files are staged. Never commit:
   - model weights (`*.safetensors`, `*.pt`, `*.pth`), anything under `models\` or `outputs\`
   - datasets, or any file over 50 MB (GitHub rejects files over 100 MB)
   - secrets or tokens (for example a Hugging Face token)
3. Keep `.bat` files with CRLF line endings. `.gitattributes` enforces this; a `.bat` with LF endings
   can break `goto` labels in `cmd`.
4. Write commit messages as a short imperative summary line (for example `Add DAgger round 2 scripts`),
   with optional detail in the body.
5. Commit author email: this repo is configured locally (`git config user.email`) with the owner's
   GitHub no-reply address so their real email never appears in public history. Do not change it, and
   do not commit with any other email. Check it with `git config user.email` before the first commit
   of a session.
6. Never rewrite history that has been pushed (`git push --force`, rebasing or amending pushed commits)
   unless the owner explicitly asks.

## Deleting files

Do not delete checkpoints or datasets without the owner's explicit confirmation of the exact paths.
A cleanup script once deleted the only trained checkpoint (`090000`), which cost a full retrain.
