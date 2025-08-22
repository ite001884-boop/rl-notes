Bellman Equations & Dynamic Programming

Bellman Expectation (in words)

- For a given policy π, Vπ(s) equals the expected immediate reward plus discounted value of the next state after sampling a ~ π(.|s) and s' ~ P(.|s,a).
- Similarly, Qπ(s,a) equals immediate reward plus discounted expected value of the next state’s action under π.

Bellman Optimality (in words)

- V*(s) equals the best achievable expected return over choices of a.
- Q*(s,a) equals immediate reward plus discounted value of the best action at the next state.

Dynamic Programming (DP)

- Policy evaluation: iteratively apply Bellman expectation backup to approximate Vπ.
- Policy improvement: update π to be greedy w.r.t. current values.
- Policy iteration: alternate evaluation and improvement until stable.
- Value iteration: skip full evaluation; repeatedly apply optimality backup until convergence.

Pseudocode: Value Iteration (tabular)

```
initialize V(s)=0 for all s
repeat until change < threshold:
  for each state s:
    V(s) = max_a [ R(s,a) + γ * Σ_{s'} P(s'|s,a) * V(s') ]
derive greedy policy π(s) = argmax_a [ ... ]
```

When to Use DP

- Small, known MDPs where you can enumerate states, actions, and transitions.
- As a conceptual baseline and for testing value-based ideas.

Worked Example (Tiny Gridworld)

- 2x2 grid, deterministic moves, reward = −1 per step, terminal at bottom-right.
- Initialize V=0. One iteration update for top-left (s0): try actions Right and Down only.
- V(s0) = max_a [ r + γ V(s') ] = max( −1 + γ·0, −1 + γ·0 ) = −1.
- Repeat across states; values propagate back from the terminal; with more iterations, V(s) reflects shortest-path costs.

Further Reading

- Sutton & Barto — Ch. 4 (DP): http://incompleteideas.net/book/RLbook2020.pdf
