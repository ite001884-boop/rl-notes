Q-Learning and SARSA (Tabular)

Q-Learning (Off-Policy)

- Target uses max over next-state actions: r + γ max_{a'} Q(s',a').
- Behavior can be exploratory (e.g., ε-greedy) while learning the greedy policy.
- Converges under suitable conditions with decaying learning rates and sufficient exploration.

SARSA (On-Policy)

- Target uses the action actually taken next: r + γ Q(s', a_next).
- Learns the value of the behavior policy (e.g., ε-greedy), often safer near cliffs/hazards.

Shared Structure

- Initialize Q(s,a) arbitrarily.
- Loop episodes: at each step, choose action with ε-greedy, observe r,s', update Q.

ε-Greedy Exploration

- With probability ε pick a random action, else act greedily.
- Anneal ε over time to shift from exploration to exploitation.

CliffWalking Intuition

- Q-learning may learn to skim near the cliff to be faster (more reward) but risky.
- SARSA tends to learn safer paths because its updates consider exploratory actions.

Pseudocode (both, tabular)

```
initialize Q(s,a)=0
for each episode:
  s = reset(); a = ε-greedy(Q(s,.))
  while not done:
    s', r, done = step(a)
    if method == 'SARSA':
      a' = ε-greedy(Q(s',.))
      target = r + γ * Q(s', a')
    else:  # Q-learning
      target = r + γ * max_{a'} Q(s', a')
    Q(s,a) += α * (target - Q(s,a))
    s, a = s', (a' if SARSA else ε-greedy(Q(s',.)))
```

Minimal Python Skeleton (Q-Learning)

```
Q = defaultdict(lambda: np.zeros(n_actions))
for episode in range(N):
  s, done = env.reset(), False
  while not done:
    if np.random.rand() < ε: a = env.action_space.sample()
    else: a = np.argmax(Q[s])
    s2, r, done, info = env.step(a)
    Q[s][a] += α * (r + γ * np.max(Q[s2]) - Q[s][a])
    s = s2
```

Hyperparameter Hints

- ε: start 1.0 → 0.05 over training; keep a small floor to avoid stagnation.
- α: 0.1 → 0.01 decay; γ: 0.95–0.99.
- Use reward clipping for sparse/unstable rewards; log success rate not just return.

Further Reading

- Sutton & Barto — Ch. 6 (TD Control): http://incompleteideas.net/book/RLbook2020.pdf
- Watkins & Dayan — Q-learning: https://www.cs.rhul.ac.uk/~chrisw/new_5020/qlearning.pdf
