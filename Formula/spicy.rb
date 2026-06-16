class Spicy < Formula
  desc "Agent activity monitor — watch Claude, pi, and other agents in real time"
  homepage "https://github.com/JSilvas/Spicy"
  url "https://github.com/JSilvas/Spicy/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  license "MIT"

  depends_on "uv"

  def install
    libexec.install Dir["*"]
    (bin/"spicy").write <<~EOS
      #!/bin/zsh
      cd #{libexec} && exec uv run canvas/server.py "$@"
    EOS
  end

  def caveats
    <<~EOS
      Run spicy with one or more source flags:

        spicy --sessions          # Claude Code sessions
        spicy --pi                # pi agent sessions
        spicy --agy               # antigravity-cli sessions
        spicy --test              # demo card (all visual states)

      Then open http://localhost:8765 in your browser.
    EOS
  end

  test do
    assert_predicate bin/"spicy", :exist?
  end
end
