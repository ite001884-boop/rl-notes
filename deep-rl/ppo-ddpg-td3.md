PPO, DDPG, and TD3 (Deep RL)

PPO (Proximal Policy Optimization)

- Clipped policy gradient objective that restricts the magnitude of policy updates.
- Works well out-of-the-box for many tasks; combines advantage estimation (GAE), clipping, and entropy bonus.

DDPG (Deep Deterministic Policy Gradient)

- Actor–critic for continuous control with deterministic policy and target networks.
- Uses off-policy learning and replay buffer; add noise (e.g., OU or Gaussian) for exploration.

TD3 (Twin Delayed DDPG)

- Improves DDPG via twin critics (min to reduce overestimation), target policy smoothing, and delayed actor updates.

Implementation Hints

- Normalize observations and clip actions to valid ranges.
- For PPO: tune clip range, batch size, and number of epochs per batch.
- For DDPG/TD3: use soft target updates (τ≈0.005) and sufficient replay size.

PPO Training Loop (Clipped Objective)

```
collect trajectories (T steps) with current policy π_θ
compute advantages A and value targets
for K epochs:
  for minibatch of data:
    r = π_θ(a|s) / π_θ_old(a|s)
    L_clip = E[min(r*A, clip(r, 1−ε, 1+ε)*A)]
    loss = −L_clip + c_vf * (V_θ − target)^2 − c_ent * Entropy(π_θ)
    update θ by descending loss
set π_θ_old ← π_θ
```

DDPG/TD3 Essentials

- Off-policy actor–critic with replay and target networks; TD3 reduces overestimation by taking min of twin critics and delaying actor updates.

Further Reading

- PPO: https://arxiv.org/abs/1707.06347
- DDPG: https://arxiv.org/abs/1509.02971
- TD3: https://arxiv.org/abs/1802.09477
- Spinning Up — Algorithm docs: https://spinningup.openai.com/en/latest/
