class Spicy < Formula
  desc "Agent activity monitor — watch Claude, pi, and other agents in real time"
  homepage "https://github.com/JSilvas/Spicy"
  license "MIT"

  head "https://github.com/JSilvas/Spicy.git", using: :git, branch: "main"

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
