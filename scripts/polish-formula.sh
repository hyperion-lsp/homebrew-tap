#!/usr/bin/env bash
# Adapt dist's generated formula to Homebrew's style and strict audit.
# Keep the release URLs and checksums, normalize the version and license,
# remove unused alias helpers, and add an executable smoke test.
#
# Usage: scripts/polish-formula.sh Formula/hyperion-lsp.rb
set -euo pipefail

formula="${1:?usage: polish-formula.sh <formula.rb>}"

# Homebrew derives the version from the release URL.
sed -i '/^  version "[^"]*"$/d' "$formula"

# PolyForm Shield 1.0.0 is a valid SPDX id, but Homebrew's list lacks it.
sed -i 's|^  license "PolyForm-Shield-1\.0\.0"$|  # PolyForm Shield 1.0.0 is source-available; Homebrew has no SPDX entry for it.\n  license :cannot_represent|' "$formula"

# dist emits an alias table even when every target has zero aliases. Remove
# the unused methods only for that shape; a real alias must survive polishing.
ruby -e '
  formula = File.read(ARGV.fetch(0))
  if formula.sub!(/^  BINARY_ALIASES = \{\n(?:    "[^"]+":\s*\{\},?\n)+  \}(?:\.freeze)?\n\n/, "")
    %w[target_triple install_binary_aliases!].each do |method|
      formula.sub!(/^  def #{Regexp.escape(method)}\n.*?^  end\n\n/m, "") or abort "missing #{method} helper"
    end
    formula.sub!(/^    install_binary_aliases!\n\n/, "") or abort "missing alias installation"
    File.write(ARGV.fetch(0), formula)
  end
' "$formula"

# Smoke test: the binary runs and reports the formula's version.
if ! grep -q '^  test do$' "$formula"; then
  # The formula's final line is the `end` closing the class.
  last="$(tail -n 1 "$formula")"
  [ "$last" = "end" ] || { echo "unexpected formula layout: last line is '$last'" >&2; exit 1; }
  head -n -1 "$formula" > "$formula.new"
  cat >> "$formula.new" <<'RUBY'

  test do
    assert_match version.to_s, shell_output("#{bin}/hyperion-lsp --version")
  end
end
RUBY
  mv "$formula.new" "$formula"
fi

# Homebrew's own style autocorrections (alignment, frozen constants, commas).
if command -v brew >/dev/null 2>&1; then
  brew style --fix "$formula"
fi
ruby -c "$formula" >/dev/null
