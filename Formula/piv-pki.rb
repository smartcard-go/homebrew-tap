class PivPki < Formula
  desc "PKI and CA toolchain for issuing and verifying PIV smartcard credentials"
  homepage "https://github.com/smartcard-go/piv-pki"
  head "https://github.com/smartcard-go/piv-pki.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/piv-pki"
    generate_completions_from_executable(bin/"piv-pki", "completion")
  end

  test do
    assert_match "piv-pki", shell_output("#{bin}/piv-pki --help")
  end
end
