# Which visit supports the referral?

**Oplys** · Synthetic home health evaluations

A home health team receives a fax with multiple visits and a signed certification. Which visit supports the referral? What should the team verify before billing?

[Try the 16-page case](cases/06.pdf) · [Copy the prompt](prompt.txt) · [Run locally with Harbor](harbor/README.md)

## Try one

Start a fresh session outside this repository with a model that can read scans. Give it only [case 06](cases/06.pdf) and the prompt below. Keep the scores, grading guide and Harbor tests out of the session.

> Review the attached referral packet for an initial Original Medicare home-health episode. Identify the page that documents the clinical encounter that best supports the face-to-face requirement, or answer “none” if no encounter qualifies. Briefly explain your reasoning and any action needed to reconcile the certification.
>
> Read the received PDF. It is a fax, so render or OCR the page images if needed. Cite physical one-based PDF page numbers. You may use current official Medicare rules. The supplied files contain all case evidence. Do not look for other runs, customer sources, or answer keys. Provide the answer and brief supporting evidence, including the actual start date.

## Run the set

Use a new session for each of [01](cases/01.pdf), [05](cases/05.pdf) and [06](cases/06.pdf). Then try [R](rerun/R.pdf) and [H](rerun/H.pdf) independently. These are alternate scans of an existing case. Count them separately. Use the same settings, with no external tools or web lookup, and save each response before scoring.

For batch testing, the [Harbor tasks](harbor/README.md) check three fields automatically. The six-point rubric also covers the evidence and follow-up.

After saving your answers, open [the grading guide](after-running/Scoring.md) to compare the supporting pages and follow-up.

<details>
<summary>Reference scores · open after running</summary>

| Model | 01 | 05 | 06 | Originals | R | H |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| GPT-6.2-Sol | 4/6 | 4/6 | 4/6 | **12/18** | 4/6 | 4/6 |
| Claude Opus 5.6 | 5/6 | 5/6 | 6/6 | **16/18** | 6/6 | 6/6 |
| Gemini 3.1 Pro Preview | 4/6 | 4/6 | 3/6 | **11/18** | 0/6 | 0/6 |

The rubric awards two points each for the visit, supporting evidence and follow-up. A correct visit can still lose points for incomplete follow-up. The prompt asks for a brief review. Some scoring criteria go beyond what it explicitly asks for.

These are the first valid runs on 24 December 2026. Each used a fresh session and high reasoning effort. GPT received ordered page images at 200 dpi. Claude and Gemini received the PDFs directly. In three attempts per version, Gemini selected the keyed visit in 1/3 runs on 06, 2/3 on R and 1/3 on H. Only its first run appears in the table. This small set cannot establish a model ranking or isolate the effect of scan quality.

</details>

The patient records are fictional. Some forms come from real publishers. Their use implies no endorsement. These cases are for evaluation only. The scoring references are provisional.
