# Financial model inputs and interpretation

This file defines the planned formula workbook. All figures below are planning assumptions, not researched facts. Currency is INR unless noted. The concept is a small-business finance-readiness workspace; no lender partnership or revenue has been validated.

## Base-case assumptions
- Monthly subscription: ₹999 per business.
- Gross margin: 80% (assumed cloud/support delivery economics).
- Monthly customer churn: 4%.
- New paying businesses: 40 in month 1, increasing by 30 per month to 370 in month 12 (assumption).
- Customer acquisition cost: ₹4,000 per new paying business.
- Fixed operating costs: ₹650,000 per month (lean India team, contractors, hosting, legal/accounting, and sales; rough assumption).
- Initial investment: ₹3,500,000.
- No setup revenue, taxes, financing costs, or working capital included in initial model.

## Scenario ranges
- Conservative: ₹799/month, 72% gross margin, 7% monthly churn, CAC ₹6,500, 20 new customers in month 1 growing 10 monthly, fixed expense ₹600,000/month, initial investment ₹3,000,000.
- Moderate: base case above.
- Aggressive: ₹1,499/month, 84% gross margin, 3% monthly churn, CAC ₹2,800, 60 new customers in month 1 growing 75 monthly, fixed expense ₹900,000/month, initial investment ₹5,000,000.

## Formula definitions
- Ending customers = prior month ending customers × (1 − monthly churn) + new customers.
- Revenue = ending customers × monthly subscription.
- Gross profit = revenue × gross margin.
- Acquisition expense = new customers × CAC.
- Operating profit = gross profit − fixed operating expense − acquisition expense.
- Cash balance starts at initial investment and adds operating profit monthly.
- Break-even means monthly operating profit turns positive; cash payback is the first month cumulative cash balance returns to or above initial investment. These are different measures.

## Interpretation limits
The price and customer trajectory are hypotheses, not estimates derived from a tested funnel. With a ₹999 average subscription and high CAC, profitability depends on a sufficiently large customer base, channel partnerships, and retention. No market size or sales conversion rate has been independently established. A sensitivity analysis should vary price, churn, acquisition cost, and fixed expense before any investment decision.
