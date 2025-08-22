Monte Carlo vs. Temporal-Difference (TD)

Monte Carlo (MC)

- Learn from complete episodes by averaging actual returns.
- Pros: unbiased estimates; simple; no model required.
- Cons: must wait until episodes end; high variance.

Temporal-Difference (TD)

- Learn from incomplete episodes using bootstrapping (use current value estimate for next state).
- Pros: online, incremental updates; lower variance; can learn during episode.
- Cons: biased early on due to bootstrapping.

TD(0) Update (in words)

- Move V(s) toward r + γ V(s') with a learning rate α.

MC vs. TD: When to Prefer

- MC for episodic tasks where unbiased returns are easy to compute.
- TD for continuing tasks or when you need faster, online learning.

Practical Tip

- Combine them via eligibility traces (TD(λ)) to trade off bias and variance.

Small Numeric Example (TD(0))

- Suppose V(s)=0, γ=0.9. You observe transition s→s' with reward r=+1, and current V(s')=0.5.
- TD target = r + γV(s') = 1 + 0.9·0.5 = 1.45.
- With α=0.1, new V(s) = 0 + 0.1·(1.45 − 0) = 0.145.

Hyperparameter Hints

- α (learning rate): start 0.1 for tabular, decay slowly; smaller for noisy tasks.
- γ (discount): 0.95–0.99 for long-horizon; 0.9 for shorter tasks.

Further Reading

- Sutton & Barto — Ch. 5 (MC) and Ch. 6 (TD): http://incompleteideas.net/book/RLbook2020.pdf
