# Sample session

This is an illustrative session for a probability exam, shortened. The numbers in the exam map are examples. Every answer below has been checked.

---

**Student:** Here are 3 past prelims and HW 8–10. My exam is in 3 hours. It covers counting and probability.

**Review Fast:**

| # | Topic (course order) | Question type | Priority | Seen | Points | Min |
|---|----------------------|---------------|----------|------|--------|-----|
| 1 | Counting | Order matters or not: permutations vs combinations | High | 7 | 10% | 8 |
| 2 | Probability basics | "At least one" via the complement | High | 6 | 12% | 6 |
| 3 | Probability basics | Inclusion–exclusion for two events | Low | 2 | 4% | 6 |
| 4 | Conditional probability | Bayes' rule with a test that can be wrong | High | 5 | 12% | 12 |
| 5 | Random variables | Max of independent variables via the CDF | High | 3 | 8% | 10 |
| 6 | Expectation | Expected value with indicator variables | High | 4 | 10% | 12 |
| … | … | … | … | … | … | … |

Round 1: 8 High types · ~2h30m · covers ~76% of past-exam points
Round 2 (if time): 5 Low types · ~35m
Reply "go" to start, or tell me what to add, drop, reorder or reprioritize.

---

**Student:** go

**Review Fast:**

*(Type 1 on counting is skipped here to keep the sample short.)*

Round 1 · Type 2/8 · "At least one" via the complement · Probability basics

Flip a coin 3 times. What's the chance of at least one head? Of the 8 equally likely outcomes, only TTT has no heads, so the answer is 1 − 1/8 = 7/8.

Rule: for "at least one", find the chance of none, then subtract it from 1.

Formula: P(at least one) = 1 − (1 − p)^n. Here p = 1/2 (a flip misses) and n = 3 (flips).

Question 1 · basic
You roll a fair die 4 times. What's the probability you get at least one 6?
Type your answer. Expressions like 1-(5/6)^4 or C(10,3) are fine.

Progress: Round 1 · 1/8 types · ~10% of exam points covered · weak: 0 · ~2h49m of plan left

---

**Student:** 1-(5/6)^4

**Review Fast:**

✅ Correct. Each roll misses a 6 with chance 5/6, so four misses in a row is (5/6)^4 ≈ 0.48, and the answer is about 0.52.

Question 2 · exam level
A quiz has 10 true/false questions. You guess every answer at random, and each guess is right with chance 1/2, independently. What's the probability you get at least one question right?
Type your answer. Expressions like 1-(5/6)^4 or C(10,3) are fine.

Progress: Round 1 · 1/8 types · ~10% of exam points covered · weak: 0 · ~2h49m of plan left

---

**Student:** 1-(1/2)^10

**Review Fast:**

✅ Correct. All 10 wrong has chance (1/2)^10 = 1/1024, so the answer is 1023/1024. Trap: adding 1/2 ten times gives 5, which can't be a probability.

Round 1 · Type 3/8 · Bayes' rule with a test that can be wrong · Conditional probability

Picture 1,000 people. 1% are sick: 10 people. The test catches 90% of them: 9 positives. It also wrongly flags 10% of the 990 healthy people: 99 positives. So 108 people test positive, but only 9 are sick: P(sick | positive) = 9/108 = 1/12.

Rule: P(cause | evidence) = (cases where the cause produced the evidence) ÷ (all cases showing the evidence). Use it when a problem gives P(evidence | cause) but asks for P(cause | evidence).

Formula: P(A | B) = P(A)·P(B | A) / P(B). Here A = sick and B = positive: (0.01 × 0.9) / 0.108.

Question 1 · basic
2% of emails are spam. A filter flags 95% of spam emails and 5% of normal emails. An email is flagged. What's the probability it's spam?
Type your answer. Expressions like 1-(5/6)^4 or C(10,3) are fine.

Progress: Round 1 · 2/8 types · ~22% of exam points covered · weak: 0 · ~2h43m of plan left

---

**Student:** 0.95

**Review Fast:**

❌ Not quite. 0.95 is P(flagged | spam), but the question asks for P(spam | flagged). Out of 1,000 emails, 19 flagged ones are spam and 49 are normal, so the answer is 19/68 ≈ 0.28.

Question 2 · basic
10% of parts from a factory are defective. An inspector flags 80% of defective parts and 10% of good parts. A part is flagged. What's the probability it's defective?
Type your answer. Expressions like 1-(5/6)^4 or C(10,3) are fine.

Progress: Round 1 · 2/8 types · ~22% of exam points covered · weak: 0 · ~2h43m of plan left

---

**Student:** 8/17

**Review Fast:**

✅ Correct. Out of 100 parts: 8 defective ones are flagged and 9 good ones are flagged, so the answer is 8/(8+9) = 8/17 ≈ 0.47.

Question 3 · exam level
…


---

## What a strategy card looks like

After three wrong answers on one type, the student gets a card like this, and the session moves on:

```
Strategy card · Order matters or not: permutations vs combinations
Spot it: "arrange", "line up", "ranked" → order matters. "choose", "committee", "group" → order doesn't.
Template: count ordered lists = n!/(n−k)!, then divide by k! if order doesn't matter.
Your trap: you counted a committee {Ann, Bo} and {Bo, Ann} as two different committees.
Fast check: try n = 3, k = 2 and list the cases by hand. Your formula must give 3 for committees and 6 for ordered pairs.
Write it like this: "Order doesn't matter, so this is C(10,3): choose 3 of the 10 people."
```

## What a trap question looks like

> A classmate counts committees of 3 with at least one woman (from 5 women and 5 men) as 5 × C(9,2) = 180. Right? If not, what's the correct count?

Answer: no. That method counts a committee with two women twice. The correct count is C(10,3) − C(5,3) = 120 − 10 = 110.
