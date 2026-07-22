class Repipe < Formula
  desc "Trigger a CI pipeline and auto-retry it when it fails with a transient error"
  homepage "https://github.com/AbhayG21/repipe"
  url "https://github.com/AbhayG21/repipe/releases/download/v2.1.0/repipe", using: :nounzip
  sha256 "747a2623d22cfae80f53cc7443c61f88952d5f3b73a42112ccc0202d8d85315d"
  license "MIT"

  depends_on "python@3.12"

  def install
    # repipe ships as a single stdlib zipapp. Keep it whole (:nounzip above),
    # install it into libexec, and run it through Homebrew's Python 3.12 so we
    # never fall back to a system python older than 3.11 (which lacks tomllib).
    libexec.install "repipe"
    (bin/"repipe").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("python@3.12")}/python3.12" "#{libexec}/repipe" "$@"
    SH
    chmod 0755, bin/"repipe"
  end

  test do
    assert_match "repipe #{version}", shell_output("#{bin}/repipe version")
  end
end
