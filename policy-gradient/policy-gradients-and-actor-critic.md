Policy Gradients and Actor–Critic

Why Policy Gradients

- Directly optimize the policy; naturally handle continuous actions; stochastic policies aid exploration.

REINFORCE (Vanilla Policy Gradient)

- Estimate gradient of expected return by weighting log-probabilities with returns or advantages.
- High variance; reduce it using a baseline (e.g., value function) and advantage normalization.

Actor–Critic

- Actor: the policy network outputting actions.
- Critic: value function estimating V(s) or Q(s,a) to provide a lower-variance advantage signal.
- Update actor with advantages; update critic by minimizing value prediction error.

Entropy Regularization

- Encourage exploration by adding an entropy bonus to the loss.

Stability Tips

- Normalize advantages; clip gradients; use separate optimizers for actor and critic.
- Use reward scaling and observation normalization when needed.

REINFORCE (High-Level)

```
collect trajectories τ = {(s_t,a_t,r_t)}
compute returns G_t (discounted sums)
for t in τ:
  loss_actor += - log π(a_t|s_t) * (G_t - b(s_t))   # b is baseline (e.g., V(s))
update actor to minimize loss_actor
```

Advantage Actor–Critic (A2C-like)

```
for each rollout (T steps):
  δ_t = r_t + γ V(s_{t+1}) - V(s_t)        # TD error
  A_t ≈ δ_t or use GAE                      # advantage estimate
  loss_actor += - log π(a_t|s_t) * A_t - β * Entropy(π(.|s_t))
  loss_critic += (r_t + γ V(s_{t+1}) - V(s_t))^2
update actor, critic (optionally with shared backbone)
```

Further Reading

- Spinning Up — Policy Gradient & Actor–Critic: https://spinningup.openai.com/en/latest/
- Sutton & Barto — Ch. 13 (Policy Gradient): http://incompleteideas.net/book/RLbook2020.pdf
