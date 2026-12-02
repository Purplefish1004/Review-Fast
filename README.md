# Review Fast

**Cram a STEM exam in 3 hours.**

Review Fast is an AI exam coach that you load into Claude, ChatGPT, Gemini or any other chatbot. Give it your past exams, and it does three things:

1. **Maps the exam.** It finds the question types your exam actually asks, ranks them by how many points they're worth, and cuts the list to fit the time you have left.
2. **Teaches one type at a time, assuming you've never seen it.** You get a tiny worked example, the rule in plain words, and a formula only at the end.
3. **Tests you right away.** You get one question at a time. Get it right and you move on. Get it wrong and you get a new question aimed at your mistake. After three misses you get a strategy card, and the type goes on your list for the final sprint.

It runs on your phone, needs no install or API key, and uses the chatbot subscription you already have.

## What a session looks like

```
Type 1/12 · "At least one" via the complement · Probability basics

Flip a coin 3 times. What's the chance of at least one head? There are 8 equally
likely outcomes. Only one of them, TTT, has no heads. So the answer is 1 − 1/8 = 7/8.

Rule: when a question says "at least one", work out the chance of none,
then subtract it from 1.

Question 1
You roll a fair die 4 times. What's the probability you get at least one 6?

> 1-(5/6)^4

✅ Correct. Each roll misses a 6 with chance 5/6, so four misses is (5/6)^4 ≈ 0.48,
and the answer is about 0.52.

Progress: 1/12 types · ~12% of exam points covered · weak: 0 · ~2h51m of plan left
```

See the full [sample session](examples/sample-session.md), including the exam map, a wrong answer, a strategy card and a trap question.

## Install

### Claude (recommended)

1. Download [`review-fast.zip`](review-fast.zip).
2. In Claude, go to **Customize → Skills**, click **+**, then **Create skill → Upload a skill**, and choose the zip.
3. Start a new chat, upload your past exams, and say something like *"Help me cram for my probability final, I have 3 hours."*

Skills need code execution to be turned on in your settings. See Anthropic's guide: [Use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

### ChatGPT, Gemini, DeepSeek, Kimi and others

1. Open [`prompt.md`](prompt.md) and copy everything in it.
2. Paste it as the first message of a new chat. Or, to reuse it, paste it into the instructions of a Custom GPT, Gem or project.
3. Upload your course files and tell it how much time you have.

## What to upload

| Material | Needed? | What it's used for |
|---|---|---|
| Past exams, practice exams, quizzes, homework | **Yes** | Deciding what to teach: which question types come up and how many points they're worth |
| Answer keys | Strongly recommended | Checking the coach's answers |
| Lecture slides or textbook chapters | Optional | Matching your course's notation and definitions |
| Graded homework with grader comments | Optional | Learning where you lose points when writing up answers |

Without past exams the coach has to guess the question types, so the plan is less accurate.

## Commands

You don't need any special syntax. Just talk to it. These words are worth knowing:

- **go**: start, after you've checked the exam map
- **I don't get it**: it re-teaches the type with an even simpler example (this doesn't count as a wrong answer)
- **skip**: move on to the next type
- **sprint**: jump to the final round of weak types and trap questions
- **last minute**: for when you have under ~45 minutes. No lessons: one question each on the top 5 types, then trap questions
- **formulas don't show**: it switches to plain-text math like `(5/6)^4`

## Why it's built this way

- **Past exams decide what to teach.** Most AI study tools summarize your notes. Review Fast starts from what the exam asks.
- **Example first, formula last.** A worked case with real numbers makes the rule obvious. Then the formula is just a shortcut.
- **One question at a time.** Short lessons and immediate testing beat long explanations, especially on a phone.
- **Checked answers.** Before posting a question, the coach solves it, then checks the answer a second, independent way. If the two disagree, it rewrites the question.

## Scope

Review Fast is for **STEM problem-solving courses**: math, statistics, probability, CS theory and programming, physics, chemistry, engineering, and quantitative economics. It isn't designed for essay-based or memorization-heavy courses.

## Limits

- AI can still make mistakes. When your answer and the coach's answer disagree, check the answer key or ask your TA.
- The points percentages are estimates from your past exams. They are not a guarantee of what this year's exam will ask.
- 3 hours won't replace a semester of studying. What it gives you is the best use of the 3 hours you have.

## Contributing

The whole product is one file: [`review-fast/SKILL.md`](review-fast/SKILL.md). After you edit it, run `./scripts/build.sh` to regenerate `prompt.md` and `review-fast.zip`.

The most useful contributions are real-session reports: which course it was, what went well, and where the coach was too long, too slow or wrong. Please open an issue.

## License

[MIT](LICENSE)
