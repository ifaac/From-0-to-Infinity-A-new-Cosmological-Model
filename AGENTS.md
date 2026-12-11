# Repository instructions for AI editors

## Mandatory gate before editing README.md

Read this file and .github/README_MATH_RULES.yml before every change to the root README.md. The YAML file is the versioned formatting contract; these rules apply to every README edit, including cosmetic changes.

### Rendering rules

1. Write for the rendered GitHub repository home page, not merely for raw Markdown source.
2. Keep Markdown headings as plain prose. Never put TeX, dollar delimiters, or displayed equations in headings.
3. For inline TeX, use the protected form: dollar sign, backtick, expression, backtick, dollar sign. Do not use bare single-dollar inline math.
4. For display TeX, use GitHub fenced math blocks with the info string math. Put only the complete expression between the opening and closing fences. Do not use double-dollar display delimiters anywhere in Markdown source files.
5. Inside TeX math, do not type a raw less-than sign. Use \\lt. Keep braces balanced and expressions complete.
6. For a front-page formula whose visible rendering must be unambiguous, prefer semantic HTML plus Unicode mathematical symbols. Use sub and sup elements and HTML entities such as &lt; and &gt;. Do not put raw TeX inside that HTML presentation.
7. Never paste escaped or truncated chat output into the README. Check the complete expression, opening and closing fences, braces, subscripts, superscripts, and relation symbols.

### Required verification for every README edit

Run these commands from the repository root:

```sh
python scripts/check_markdown_math.py README.md
python -m unittest discover -s tests -p "test_*.py" -v
python scripts/check_markdown_math.py --all-markdown
```

All commands must pass before the edit is considered ready. The GitHub Actions workflow Check GitHub Markdown mathematics must also pass on the commit. It contains a dedicated README check and a repository-wide Markdown check.

Finally, inspect the rendered repository home page at:

https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model

Do not claim the rendered page was visually verified unless it was actually inspected. A passing source checker and CI run verify the enforced markup rules; they do not prove what a user's browser displays.

### Scope and honesty

- Make only the requested README change; do not rewrite research claims while fixing formatting.
- Do not silently weaken, skip, or delete a failing check to make CI green.
- If the rendered result cannot be inspected, say so plainly and do not call the visual-rendering issue fixed.
- Preserve existing mathematical notation conventions unless this file is deliberately revised and its tests are updated in the same change.
