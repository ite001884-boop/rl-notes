Environments and Tools

Popular Environment Suites

- Gymnasium / Classic control (CartPole, MountainCar, LunarLander).
- Atari (pixel-based control tasks).
- Mujoco / PyBullet (continuous control, robotics-like tasks).
- PettingZoo (multi-agent tasks).

Key Libraries (examples)

- NumPy, PyTorch, JAX/Flax, TensorFlow/Keras for function approximation.
- Weights & Biases / TensorBoard for experiment tracking.
- Hydra/Argparse for configuration; Pydantic/dataclasses for structured configs.

Reproducibility Checklist

- Fix random seeds (Python, NumPy, framework, env if supported).
- Log code version, hyperparameters, and environment versions.
- Save checkpoints, final policy, and evaluation metrics.

Evaluation Protocol

- Average returns over many episodes with exploration disabled.
- Report mean, standard deviation, and confidence intervals when possible.

Quickstart (Gymnasium)

```
import gymnasium as gym
env = gym.make("CartPole-v1")
obs, info = env.reset(seed=42)
done = False
while not done:
  action = env.action_space.sample()
  obs, reward, terminated, truncated, info = env.step(action)
  done = terminated or truncated
```

Further Reading

- Gymnasium docs: https://gymnasium.farama.org/
- Stable-Baselines3 docs: https://stable-baselines3.readthedocs.io/en/stable/
