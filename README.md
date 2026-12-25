# Nelko Print Skill

Print a single 4 × 6 PDF from an Apple silicon Mac to a Nelko PL70e-BT. This independent community skill uses [Shipping Printer Pro](https://apps.apple.com/us/app/shipping-printer-pro/id1631857729) and a native computer-use tool. It covers in-app Bluetooth discovery, local PDF selection, preview, and print verification.

## Install the skill

Give your coding agent [this repository URL](https://github.com/grapeot/nelko-print-skill) and ask it to install the skill in your workspace. Have it read the workspace's `AGENTS.md` or `CLAUDE.md` and follow the workspace routing. Register only [`skills/nelko-print/SKILL.md`](skills/nelko-print/SKILL.md) in the skill index. If there is no index, add a short pointer in the applicable workspace instructions. Store any local printer alias in your own workspace configuration.

## Print a label

Ask your agent to print a specific local PDF on your Nelko. The skill checks the selected device and label preview before submitting one print. With Swift installed, run this command from the skill checkout to check the PDF page size before opening the app.

```sh
./scripts/preflight /path/to/label.pdf
```

A physical test on a PL70e-BT produced a complete 4 × 6 print and a matching app history entry.
