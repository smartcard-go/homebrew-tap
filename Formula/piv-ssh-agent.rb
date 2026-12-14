class PivSshAgent < Formula
  desc "Pure-Go SSH agent backed by any NIST SP 800-73-5 PIV smartcard"
  homepage "https://github.com/smartcard-go/piv-ssh-agent"
  head "https://github.com/smartcard-go/piv-ssh-agent.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/piv-ssh-agent"
    generate_completions_from_executable(bin/"piv-ssh-agent", "completion")
  end

  test do
    assert_match "piv-ssh-agent", shell_output("#{bin}/piv-ssh-agent --help")
  end
end
