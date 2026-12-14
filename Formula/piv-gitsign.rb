class PivGitsign < Formula
  desc "Sign Git commits and tags (gpg.format = x509) with any PIV smartcard"
  homepage "https://github.com/smartcard-go/piv-gitsign"
  head "https://github.com/smartcard-go/piv-gitsign.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "."
    generate_completions_from_executable(bin/"piv-gitsign", "completion")
  end

  test do
    assert_match "piv-gitsign", shell_output("#{bin}/piv-gitsign --help")
  end
end
