Eligibility Traces and TD(λ)

Idea

- Credit recent and earlier states for rewards using a decaying memory of visitation called eligibility traces.

Forward vs. Backward View

- Forward: TD(λ) equals a weighted average of n-step returns.
- Backward: maintain e(s) that decays by γλ each step; update states proportionally to e(s).

Benefits

- Interpolates between MC (λ→1) and TD(0) (λ=0).
- Often learns faster by propagating reward information more quickly.

High-Level Pseudocode

```
initialize V(s)=0, e(s)=0
for each episode:
  for each step s,a,r,s':
    δ = r + γ V(s') - V(s)
    e(s) = e(s) + 1
    for all states x:
      V(x) = V(x) + α * δ * e(x)
      e(x) = γ * λ * e(x)
```

Notes

- With function approximation, replace traces over states with traces over parameters.
- In action-value methods, apply traces to Q(s,a) or to policy/value networks in actor–critic.

Further Reading

- Sutton & Barto — Eligibility Traces (Ch. 12): http://incompleteideas.net/book/RLbook2020.pdf
