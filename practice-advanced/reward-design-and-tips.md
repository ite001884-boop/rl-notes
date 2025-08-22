Reward Design and Practical Tips

Reward Shaping

- Use small, dense signals that correlate with the goal (e.g., distance to target) but beware of creating loopholes.
- Potential-based shaping preserves optimal policies while speeding learning.

Curriculum and Initialization

- Start with simpler versions of the task; increase difficulty as performance improves.
- Initialize policies near reasonable behaviors to reduce exploration burden.

Stability and Debugging

- Visualize rollouts early; many bugs are obvious to the eye.
- Sanity check: can your agent overfit a tiny environment or memorize a scripted policy?

Common Pitfalls

- Reward hacking: the agent exploits unintended signals. Add constraints or refine rewards.
- Non-stationarity: changing policies alter data—use replay buffers or target networks.
- Overfitting: evaluate on multiple seeds and, if possible, slight environment variations.

Examples of Reward Hacking

- CartPole: rewarding “survive each step” can lead to jittery oscillations; add action penalties or smoother shaping.
- Navigation: rewarding “move forward” may cause spinning in place; reward progress toward goal instead of raw speed.
- Robotics: rewarding “touch object” can cause slaps; combine with penalties for excessive force and reward for stable grasp.

Further Reading

- Potential-based Reward Shaping (Ng et al., 1999): https://arxiv.org/abs/2010.06799
- Spinning Up — Practical tips: https://spinningup.openai.com/en/latest/
