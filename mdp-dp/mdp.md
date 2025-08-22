Markov Decision Processes (MDP)

Informal Definition

- An MDP formalizes RL with states S, actions A, transition dynamics P, reward function R, and discount γ.
- Markov property: the next state and reward depend only on the current state and action, not the past.

Why MDPs Matter

- They let us reason about optimality, value functions, and policies.
- Many RL algorithms are derived from MDP assumptions.

Value Functions (in words)

- Vπ(s): expected discounted return starting in state s and following policy π.
- Qπ(s,a): expected return taking a in s then following π.

Optimality

- There exists an optimal policy π* that achieves the highest value at every state.
- Optimal values V*(s) and Q*(s,a) satisfy fixed-point equations (Bellman optimality).

Finite vs. Continuous

- Tabular setting: small, finite state–action spaces; values stored in tables.
- Function approximation: large/continuous spaces; values/policies approximated with models (e.g., neural nets).

Partial Observability

- If observations don’t fully capture the state, the MDP assumption breaks; you get a POMDP. You can stack observations or use recurrent models.

Further Reading

- Sutton & Barto — Ch. 3: http://incompleteideas.net/book/RLbook2020.pdf
- Spinning Up — Intro to RL (MDPs): https://spinningup.openai.com/en/latest/spinningup/rl_intro.html#rl-setting
