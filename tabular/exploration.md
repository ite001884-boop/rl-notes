Exploration Strategies (Tabular Focus)

ε-Greedy

- Simple and effective; anneal ε from high to low.

Softmax/Boltzmann

- Sample actions with probability proportional to exp(Q/temperature). High temperature explores more.

Upper Confidence Bound (UCB) for Bandits

- Favor actions with high value estimates and high uncertainty.

Optimistic Initialization

- Start with high Q-values so the agent must try actions to disconfirm optimism.

Count-Based Exploration (Small MDPs)

- Add a bonus inversely proportional to visitation counts to encourage novelty.

Practical Tips

- Log per-action selection frequencies to catch stuck policies.
- Ensure exploration remains non-zero until performance stabilizes.

Further Reading

- Sutton & Barto — Ch. 2 (Bandits, ε-greedy, UCB): http://incompleteideas.net/book/RLbook2020.pdf
