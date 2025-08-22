RL Projects (With Acceptance Criteria)

How to Use

- Each project lists goal, environment, starter hints, and acceptance criteria. Use fixed seeds for final evaluation unless stated otherwise.

1) Tabular Blackjack — Monte Carlo Control

- Goal: Learn an on-policy control agent via MC exploring starts.
- Env: Blackjack (episodic, discrete).
- Criteria:
  - Average return ≥ 0.0 over 100k evaluation hands.
  - Learning curve showing improvement vs. episodes.
  - Code logs: episode returns, policy changes; reproducible with fixed seed.

2) FrozenLake 8x8 — SARSA vs. Q-Learning

- Goal: Compare on-policy SARSA vs. off-policy Q-learning.
- Env: FrozenLake-v1 (slippery, 8x8).
- Criteria:
  - Best method achieves average success rate ≥ 0.7 over 5k eval episodes.
  - Plot success rate vs. episodes for both methods.
  - Brief analysis explaining differences observed.

3) Taxi-v3 — Tabular Q-Learning with ε-Annealing

- Goal: Solve Taxi with efficient ε schedule and learning rate decay.
- Criteria:
  - Average return ≥ 7.0 over 5k episodes without exploration at eval.
  - Convergence plot; show effect of ε schedule.
  - Save final Q-table and greedy policy visualization.

4) CliffWalking — Safe Learning with SARSA

- Goal: Demonstrate SARSA’s safer behavior vs. Q-learning near cliffs.
- Criteria:
  - SARSA achieves higher average return than Q-learning after convergence.
  - Trajectory heatmaps showing paths avoiding the cliff.
  - Explanation of on-policy target effect.

5) Gridworld — Value Iteration Baseline

- Goal: Implement value iteration; derive optimal policy in known MDP.
- Criteria:
  - Converged V(s) within tolerance; greedy policy matches analytic optimum.
  - Unit test verifying Bellman optimality residual < threshold.

6) CartPole-v1 — Deep Q-Network (DQN)

- Goal: Train DQN with target network and replay.
- Criteria:
  - Average episodic return ≥ 475 over 100 consecutive episodes.
  - Ablation: show performance drop without target or without replay.
  - Submit learning curves and final evaluation video/gif.

7) LunarLander-v2 — Advantage Actor–Critic (A2C/A3C)

- Goal: Implement synchronous A2C or simple A3C variant.
- Criteria:
  - Average return ≥ 200 over 100 episodes.
  - Use entropy bonus and advantage normalization; show effect in ablation.

8) PongNoFrameskip-v4 — Double DQN + Dueling

- Goal: Train pixel-based agent with Double DQN and dueling heads.
- Criteria:
  - Beat random baseline by large margin; achieve average score ≥ 15.
  - Replay buffer size, epsilon schedule, and preprocessing documented.

9) MountainCarContinuous-v0 — DDPG

- Goal: Continuous control with DDPG and soft target updates.
- Criteria:
  - Average return ≥ 90 over 100 episodes.
  - Exploration noise comparison: OU vs. Gaussian.

10) BipedalWalker-v3 — TD3

- Goal: Implement TD3 with twin critics and policy delay.
- Criteria:
  - Average return ≥ 250 over 100 episodes.
  - Plot critic value estimates; demonstrate reduced overestimation vs. DDPG.

11) PPO on LunarLanderContinuous-v2

- Goal: Train PPO with GAE and clipping.
- Criteria:
  - Average return ≥ 200 over 100 episodes.
  - Hyperparameters (clip, epochs, batch size) sweep table; pick best.

12) Multi-Armed Bandit — UCB vs. ε-Greedy

- Goal: Compare regret of UCB and ε-greedy on stationary bandits.
- Criteria:
  - Plot cumulative regret and percent optimal action over time.
  - UCB shows lower regret on average for well-tuned parameters.

13) Dyna-Q in Gridworld — Model-Based RL

- Goal: Integrate planning updates using a learned model.
- Criteria:
  - With planning steps k>0, learning is faster than k=0.
  - Plot sample-efficiency improvement vs. k.

14) Behavioral Cloning — CartPole Expert

- Goal: Learn a policy from expert demonstrations without environment rewards.
- Criteria:
  - Achieve ≥ 450 average return using only expert data.
  - Report training/validation imitation loss; address covariate shift.

15) Offline RL — DQN from Logged Buffer (CartPole)

- Goal: Train a DQN using only a fixed dataset (no env interaction).
- Criteria:
  - Achieve ≥ 350 average return without online updates.
  - Include conservative techniques (e.g., action filtering or penalty) and show effect.

16) Safe RL — Constrained CartPole

- Goal: Maximize reward while keeping pole angle within safety limits.
- Criteria:
  - ≤ 1% steps violate safety constraint during evaluation.
  - Show learning curves for reward and constraint cost; final policy meets both.

17) Self-Play — Rock–Paper–Scissors

- Goal: Train two agents via self-play to reach Nash-like randomized strategies.
- Criteria:
  - Policies converge to roughly uniform action distribution.
  - Demonstrate lack of exploitable deterministic cycles.

18) Robustness — Domain Randomization on CartPole

- Goal: Train a policy robust to random variations (e.g., mass, friction).
- Criteria:
  - Policy maintains ≥ 400 average return across randomized test settings.
- Report train vs. test performance; discuss generalization gap.

Deliverables (for any project you pick)

- Clean, well-structured code with README describing setup and usage.
- Plots: training curve(s), and evaluation metrics with seeds reported.
- Checkpointed model and evaluation script; deterministic eval where applicable.
- Short write-up: problem, approach, results, and what you would try next.

References

- Gymnasium environment docs: https://gymnasium.farama.org/
- Stable-Baselines3 examples and docs: https://stable-baselines3.readthedocs.io/en/stable/
- Algorithm papers (DQN, PPO, DDPG, TD3, GAE): see SOURCES.md
