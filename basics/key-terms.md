Key Terms (Quick Reference)

- Episode: a complete trajectory from start to terminal state.
- Step/Transition: one interaction (state, action, reward, next state).
- Return: sum of (possibly discounted) future rewards.
- Discount gamma (γ): 0–1 weight for future rewards; lower γ cares more about immediate rewards.
- Policy π(a|s): probability of taking action a in state s.
- Value V(s): expected return from state s under a policy.
- Action-value Q(s,a): expected return from taking action a in s, then following the policy.
- Advantage A(s,a): how much better an action is than average at state s.
- Exploration: trying uncertain actions to learn.
- Exploitation: choosing the best-known action.
- On-policy: learn about the policy you are executing.
- Off-policy: learn about a target policy while following another (e.g., behavior) policy.
- Bootstrapping: update using estimates of future returns (e.g., TD methods).
- Experience replay: reusing stored transitions to stabilize/accelerate learning.

Further Reading

- Sutton & Barto — Core definitions: http://incompleteideas.net/book/the-book-2nd.html
- Spinning Up — RL terminology: https://spinningup.openai.com/en/latest/spinningup/rl_intro.html#key-concepts
