import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))

from check_markdown_math import validate_markdown_math


class GitHubMarkdownMathTests(unittest.TestCase):
    def test_protected_inline_math(self):
        tick = chr(96)
        text = "$" + tick + r"\sum_{i=1}^{n} a_i" + tick + "$"
        self.assertEqual(validate_markdown_math(text), [])

    def test_unprotected_inline_math_is_rejected(self):
        errors = validate_markdown_math("$\\sum_{i=1}^{n} a_i$")
        self.assertTrue(any("unprotected inline math" in error for error in errors))

    def test_fenced_display_math(self):
        fence = chr(96) * 3
        text = fence + "math\n\\sum_{i=1}^{n}i\n" + fence
        self.assertEqual(validate_markdown_math(text), [])

    def test_multiple_fenced_display_blocks(self):
        fence = chr(96) * 3
        text = fence + "math\nx=1\n" + fence + "\n\n"
        text += fence + "math\ny=2\n" + fence
        self.assertEqual(validate_markdown_math(text), [])

    def test_tex_brace_delimiters_are_accepted(self):
        fence = chr(96) * 3
        text = fence + "math\n\\left\\{x\\right\\}\n" + fence
        self.assertEqual(validate_markdown_math(text), [])

    def test_raw_less_than_sign_is_rejected(self):
        fence = chr(96) * 3
        text = fence + "math\nx < y\n" + fence
        errors = validate_markdown_math(text)
        self.assertTrue(any("less-than relation inside Markdown math" in error for error in errors))

    def test_tex_braces_and_less_than_command_are_accepted(self):
        fence = chr(96) * 3
        text = fence + "math\n\\left\\{x \\lt y\\right\\}\n" + fence
        self.assertEqual(validate_markdown_math(text), [])

    def test_literal_double_dollar_delimiters_are_rejected(self):
        text = chr(36) * 2 + "\nx=1\n" + chr(36) * 2
        errors = validate_markdown_math(text)
        self.assertTrue(any("double-dollar delimiters are prohibited" in error for error in errors))

    def test_unclosed_math_fence_is_rejected(self):
        fence = chr(96) * 3
        errors = validate_markdown_math(fence + "math\nx^2")
        self.assertTrue(any("unclosed Markdown code fence" in error for error in errors))

    def test_malformed_exp_spacing_is_rejected(self):
        tick = chr(96)
        text = "$" + tick + r"\exp!\left(x\right)" + tick + "$"
        errors = validate_markdown_math(text)
        self.assertTrue(any("malformed \\exp!" in error for error in errors))

    def test_unprotected_asymptotic_notation_is_rejected(self):
        errors = validate_markdown_math("The remainder is o(n).")
        self.assertTrue(any("unprotected mathematical notation" in error for error in errors))

    def test_unprotected_powers_and_subscripts_are_rejected(self):
        errors = validate_markdown_math("The bound is n^2 and A_b.")
        self.assertTrue(any("unprotected mathematical notation" in error for error in errors))

    def test_unprotected_tex_commands_and_greek_are_rejected(self):
        errors = validate_markdown_math(r"The term is \sum_n \eta_n.")
        self.assertTrue(any("unprotected mathematical notation" in error for error in errors))

    def test_protected_math_not_flagged_by_unprotected_scan(self):
        tick = chr(96)
        text = "The remainder is $" + tick + r"o(n)" + tick + "$."
        self.assertEqual(validate_markdown_math(text), [])

    def test_inline_code_is_not_treated_as_math(self):
        tick = chr(96)
        text = tick + "$not_math$" + tick + " and " + "$" + tick + "x+y" + tick + "$"
        self.assertEqual(validate_markdown_math(text), [])

    def test_dangling_protected_math_is_rejected(self):
        tick = chr(96)
        errors = validate_markdown_math("$" + tick + "a_i$")
        self.assertTrue(any("malformed protected inline math" in error for error in errors))

    def test_backslash_display_delimiters_are_rejected(self):
        errors = validate_markdown_math(r"\[x+y\]")
        self.assertTrue(any("backslash-bracket delimiters" in error for error in errors))

    def test_math_in_heading_is_rejected(self):
        tick = chr(96)
        errors = validate_markdown_math("# $" + tick + "x+y" + tick + "$")
        self.assertTrue(any("headings must be plain prose" in error for error in errors))

    def test_readme_uses_fenced_display_math(self):
        readme = (ROOT / "README.md").read_text(encoding="utf-8")
        self.assertIn(chr(96) * 3 + "math", readme)
        self.assertNotIn(chr(36) * 2, readme)
        self.assertIn("0\\lt V_+(1,n)\\lt\\infty", readme)
        self.assertIn("V_+(a,n)=\\infty", readme)

    def test_readme_editing_policy_is_present(self):
        policy = (ROOT / "AGENTS.md").read_text(encoding="utf-8")
        self.assertIn("Mandatory gate before editing", policy)
        self.assertIn(".github/README_MATH_RULES.yml", policy)
        self.assertIn("python scripts/check_markdown_math.py README.md", policy)
        self.assertIn("inspect the rendered repository home page", policy)
        self.assertIn("fenced math blocks", policy)

    def test_versioned_readme_math_rules_cover_required_checks(self):
        rules = (ROOT / ".github" / "README_MATH_RULES.yml").read_text(encoding="utf-8")
        self.assertIn("inline_math: protected_dollar_backtick", rules)
        self.assertIn("display_math: github_fenced_math_blocks", rules)
        self.assertIn("reject_double_dollar_delimiters: true", rules)
        self.assertIn("reject_math_in_headings: true", rules)
        self.assertIn("reject_raw_less_than_inside_tex: true", rules)
        self.assertIn("python scripts/check_markdown_math.py README.md", rules)

    def test_repository_readme_obeys_global_rule(self):
        readme = (ROOT / "README.md").read_text(encoding="utf-8")
        self.assertEqual(validate_markdown_math(readme), [])


if __name__ == "__main__":
    unittest.main()
