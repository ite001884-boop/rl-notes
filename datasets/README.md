Offline RL Datasets

This folder stores offline RL datasets used for the projects that require data (e.g., Offline RL and Imitation Learning).

What’s Included / Planned

- D4RL/Minari datasets (small, widely used):
  - D4RL/minigrid/fourrooms-v0 — small discrete env, great for quick tests.
  - D4RL/pointmaze/umaze-v2 — small continuous-navigation dataset for offline RL.

Notes

- Most RL projects here learn online and don’t need datasets. Only the Offline RL and Behavioral Cloning projects require datasets.
- We use Minari (Farama’s offline RL dataset hub) to fetch and manage datasets.

How to Download

Option A — Let the assistant run it (recommended):

- Approve network access when prompted; I’ll run `scripts/fetch_datasets.sh` to download into this folder.

Option B — Run locally:

1) Ensure Python 3.9+ and pip are available.
2) Install dependencies (user-site install):
   - `python3 -m pip install --user --break-system-packages minari huggingface_hub`
3) Download into this folder:
   - `MINARI_DATASETS_PATH=$PWD datasets/ ~/.local/bin/minari download D4RL/minigrid/fourrooms-v0`
   - `MINARI_DATASETS_PATH=$PWD datasets/ ~/.local/bin/minari download D4RL/pointmaze/umaze-v2`

Verify

- After download, you should see subfolders under `datasets/` containing Minari dataset metadata and data files.

