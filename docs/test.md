# Verification

## Offline checks

Run `tests/test-preflight.sh` on macOS with the Swift command-line tools installed. All fixtures are generated in a temporary directory. The checks cover two supported sizes, rotated and landscape pages, cropping, a multipage file, an unsupported size, encryption, invalid and missing inputs, invocation from a separate directory, and help. The macOS GitHub Actions job runs the same script.

## On-device acceptance

A working session on Apple silicon verified in-app discovery of the PL70e-BT BLE entry, the 100 × 150 mm tag-paper preview, submission of one local PDF, and its matching history entry. The operator confirmed a complete physical print. Future retests should use a synthetic label and retain only a redacted account of the outcome.
