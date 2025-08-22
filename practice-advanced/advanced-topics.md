Advanced Topics (Survey)

Model-Based RL (Planning)

- Learn a dynamics model to simulate trajectories for planning (e.g., Dyna, MPC). Can improve sample efficiency.

Distributional RL

- Predict the full distribution of returns, not just the mean; improves exploration and robustness.

Hierarchical RL

- Decompose tasks into skills/options; a higher-level policy selects skills; improves long-horizon performance.

Safe and Constrained RL

- Optimize under safety constraints (e.g., cost limits) using Lagrangian or shielding methods.

Imitation and Offline RL

- Learn from expert demonstrations (behavioral cloning, inverse RL).
- Offline RL learns solely from logged data; needs safeguards against out-of-distribution actions.

Multi-Agent RL

- Multiple learning agents interact; challenges include non-stationarity and credit assignment. Techniques: centralized training, decentralized execution.

Where to Go Next

- Pick one theme above and implement a small prototype; compare to a tabular or value-based baseline.

Further Reading

- Distributional RL (Bellemare et al., 2017): https://arxiv.org/abs/1707.06887
- Spinning Up — Advanced topics overview: https://spinningup.openai.com/en/latest/
