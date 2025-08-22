Deep Q-Networks (DQN)

Goal

- Learn Q(s,a) with a neural network for high-dimensional observations (e.g., pixels).

Two Key Stabilizers

- Target network: a periodically updated copy of the Q-network for computing targets.
- Experience replay: sample decorrelated mini-batches from a replay buffer.

Loss (in words)

- Minimize the squared difference between Q(s,a) and r + γ max_{a'} Q_target(s',a').

Important Improvements

- Double DQN: use the online network for argmax and target network for evaluation to reduce overestimation.
- Dueling network: separate value and advantage streams to better estimate state value.
- Prioritized replay: sample more from transitions with high TD-error.

Training Tips

- Frame stacking and reward clipping help with Atari.
- Use epsilon schedules; watch for Q-value explosion—apply gradient clipping.

Algorithm Outline

1) Initialize Q-network θ and target network θ− = θ.
2) Use ε-greedy to act; store (s,a,r,s',done) in replay buffer.
3) Sample mini-batch; compute target y = r + γ·(1−done)·max_{a'} Q_{θ−}(s',a').
4) Minimize (Q_θ(s,a) − y)^2 via SGD.
5) Every C steps, update target: θ− ← θ (or Polyak average).

Typical Hyperparameters

- Replay buffer: 50k–1M transitions; batch size 32–256.
- Target update: every 1k–10k steps; γ=0.99; ε from 1.0 → 0.05.
- Optimizer: Adam with lr ~ 1e−4–1e−3; gradient norm clipping.

Further Reading

- DQN: https://arxiv.org/abs/1312.5602
- Double DQN: https://arxiv.org/abs/1509.06461
- Dueling DQN: https://arxiv.org/abs/1511.06581
- Prioritized Replay: https://arxiv.org/abs/1511.05952
