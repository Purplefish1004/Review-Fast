# Review Fast

### Learn a semester of STEM in the time you have before your exam: 3 hours or 3 days.

Upload your past exams and slides. Review Fast teaches **only what the exam tests**, one tiny lesson and one question at a time. It works even if you've never learned the material.

Works in Claude, ChatGPT, Gemini, DeepSeek and other chatbots. No install, no API key, and it runs on your phone.

---

## The loop

```mermaid
flowchart TD
    A[Upload past exams + slides] --> B[Exam map: question types in teaching order,<br/>high-priority ones first]
    B --> C[Tiny lesson, about 30 seconds]
    C --> D[Basic question]
    D -->|Right| X[Exam-level question]
    X -->|Right| E[Next question type]
    D -->|Wrong| F[New question at the same level,<br/>aimed at your mistake]
    X -->|Wrong| F
    F -->|Wrong 3 times on this type| G[Exam strategy card:<br/>how to spot it, a template, your trap]
    G --> E
    E --> C
```

**Two questions per question type: one basic, one exam-level.** A basic question checks the idea. Then comes one question at exam level. Get both right and you move on. Get one wrong and you get a new question aimed at the step you missed. Miss three and you get an exam strategy card, then you move on anyway. Nothing is wasted on things you already know.

**Teaching order, high priority first.** Topics follow the order your course teaches them, so every lesson only uses ideas you've already seen. Round 1 covers the question types worth the most points. If you have time left, Round 2 covers the rest.

**Learn a little, test a little.** Every lesson is short (usually 60–120 words) and ends with a question. It gets longer only when an idea needs more steps or you ask for more detail, and shorter when you're tired.

**No walls of text.** Every lesson follows the same order: a tiny made-up example, the rule in one or two plain sentences, and a formula only at the end, if the exam needs one. Real exam questions come after the basics: short ones are used as they are, and long ones are split into parts you can answer one at a time.

## You don't need to have learned it

Review Fast assumes you're seeing every topic for the first time. Each lesson starts from the smallest example that makes the idea obvious, and defines every new term in a few words. You should be able to answer the first question from the lesson alone, without going back to the slides.

Everything is aimed at the exam: how a question type is worded, the method that solves it, and the trap that costs points.

## What to upload

| | What | Why |
|---|---|---|
| **Required** | Past exams, or exam-style questions: homework, quizzes, practice problems | These decide what to teach: which question types come up, and how many points each one is worth |
| Optional | Textbook chapters or lecture slides | So the lessons follow your course's order, notation and definitions |

That's all it needs. Answer keys help it check its own answers.

## What it looks like

```
Round 1 · Type 1/8 · "At least one" via the complement

Flip a coin 3 times. What's the chance of at least one head?
There are 8 equally likely outcomes, and only TTT has no heads.
So the answer is 1 − 1/8 = 7/8.

Rule: for "at least one", find the chance of none, then subtract it from 1.

Question 1 · basic
You roll a fair die 4 times. What's the chance of at least one 6?
(Hint: the chance one roll isn't a 6 is 5/6.)

> 1-(5/6)^4

✅ Correct. Four misses in a row is (5/6)^4 ≈ 0.48, so the answer is about 0.52.

Question 2 · exam level
...

Round 1 · 0/8 · 0% covered · ~2h57m left
```

You can type answers as expressions like `1-(5/6)^4` or `C(10,3)`. See a [full sample session](examples/sample-session.md), including a wrong answer and a strategy card.

## Install

**Claude**

1. Download [`review-fast.zip`](review-fast.zip).
2. In Claude, go to **Customize → Skills**, click **+**, then **Create skill → Upload a skill**, and choose the zip.
3. Start a new chat, upload your files, and say: *"Help me cram for my final. I have 3 hours."*

Skills need code execution to be turned on. See [Use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

**ChatGPT, Gemini, DeepSeek and others**

Copy everything in [`prompt.md`](prompt.md), paste it as your first message, then upload your files.

## Good to know

- **You set the time:** one sitting ("2 hours") or study blocks over several days ("10 blocks of 30 minutes today, half a day before the exam"). After each block it adjusts the plan, and it can keep a progress note so you pick up exactly where you stopped.
- **Choose your scope:** say "only lectures 18–25" or "just graphs" at the start, or edit the exam map before you start.
- **Exam traps from your answer keys:** it pulls out the conventions your graders rely on (and facts like what a method returns) and flags them with ⚠️.
- **Words it understands:** `go` (start), `I don't get it` (re-teach it more simply), `too hard` (break the question into one-word steps), `more detail` (longer, more spacious explanations), `later` (save a question to redo in the sprint), `in bed` (short answers, no code), `skip`, `round 2` (learn the lower-priority types after Round 1), `sprint` (jump to a final round of your weak types and trap questions), `last minute` (for when you have under ~45 minutes).
- **Coding questions:** it starts from your course's own template code, has you fill in a line or two at a time, and suggests 1–2 easy LeetCode problems afterward.
- **STEM only:** math, statistics, CS, physics, chemistry, engineering, and other problem-solving courses.
- **AI can make mistakes.** The coach solves every question twice before posting it, but if its answer disagrees with your answer key, trust the key.

## Contributing

The whole product is one file: [`review-fast/SKILL.md`](review-fast/SKILL.md). After you edit it, run `./scripts/build.sh` to regenerate `prompt.md` and `review-fast.zip`. Reports from real exam sessions are the most useful issues you can open.

## License

[MIT](LICENSE)
