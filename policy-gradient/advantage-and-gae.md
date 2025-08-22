Advantage Functions and GAE

Advantage A(s,a)

- Measures how much better an action is compared to the average action in a state: A(s,a) = Q(s,a) − V(s).
- Using advantages reduces variance in policy gradient updates.

Generalized Advantage Estimation (GAE)

- Computes a weighted sum of n-step temporal-difference residuals with parameter λ to trade bias/variance.

High-Level GAE Recipe

1. Compute δ_t = r_t + γ V(s_{t+1}) − V(s_t).
2. Compute advantages by exponentially weighted sum of δ_t backward through the trajectory with factor γλ.
3. Normalize A across the batch and use it to update the policy.

Practical Notes

- Choose λ in [0.9, 0.97] commonly; tune with γ.
- Pair with PPO/TRPO clipping or trust regions for stability.

Tiny Walkthrough

- Suppose δ_t sequence over a 4-step rollout is [0.5, 0.2, −0.1, 0.0], with γ=0.99, λ=0.95.
- Compute A_3 = δ_3 = 0.0; A_2 = δ_2 + γλ A_3 ≈ −0.1 + 0 = −0.1; and so on backward.
- Advantages decay backward so recent TD errors weigh more, smoothing updates.

Further Reading

- GAE Paper (Schulman et al., 2015): https://arxiv.org/abs/1506.02438
- Spinning Up — GAE explanation: https://spinningup.openai.com/en/latest/
