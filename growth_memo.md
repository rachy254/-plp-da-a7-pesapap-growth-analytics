# PesaPap Growth Analytics: Growth Memo

## Result

The onboarding experiment compared the original screen (Group A) with the simplified screen (Group B).

Group A recorded a conversion rate of 10.46%, while Group B recorded 13.81%.

The absolute conversion lift was 3.34 percentage points, with a relative lift of 31.96%.

The chi-square test returned a p-value of 0.006134. The 95% confidence interval for the difference in conversion rates (B minus A) was 1.01 to 5.67 percentage points.

## Impact

The observed conversion difference suggests that the simplified onboarding experience may affect the number of users who complete conversion.

The group balance analysis also examined acquisition-channel and county distributions to assess whether the experiment groups were reasonably comparable.

The size and direction of the observed lift provide an indication of the potential business value of the new onboarding design.

## Recommendation

Roll out the simplified onboarding screen cautiously. The observed improvement is statistically significant and the confidence interval is entirely positive.

The growth team should monitor conversion, user activity and transaction performance after any implementation decision.

## Caveats

- The analysis uses synthetic data generated with seed 77 and does not represent actual PesaPap customer behaviour.
- Statistical significance does not necessarily imply a commercially meaningful improvement.
- The confidence interval is an approximate two-proportion interval.
- The signup-date validation identified transactions occurring before registration. These were excluded from post-signup behavioural analysis.
- Cohort retention for recent signup months is incomplete because the observation period is limited.
- Group balance checks do not guarantee that every potential confounding factor is balanced.
- Transaction value represents transaction volume in monetary terms, not PesaPap's actual revenue or profit.
