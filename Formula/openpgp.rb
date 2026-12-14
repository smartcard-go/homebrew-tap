class Openpgp < Formula
  desc "OpenPGP Smart Card 3.4 CLI over PC/SC (cgo-free)"
  homepage "https://github.com/smartcard-go/openpgp"
  head "https://github.com/smartcard-go/openpgp.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/openpgp"
    generate_completions_from_executable(bin/"openpgp", "completion")
  end

  test do
    assert_match "openpgp", shell_output("#{bin}/openpgp --help")
  end
end
