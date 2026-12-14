class Yubikey < Formula
  desc "YubiKey CLI for PIV (ML-DSA/ML-KEM), FIDO2, OpenPGP, OATH, Management, and SCP"
  homepage "https://github.com/smartcard-go/yubikey"
  head "https://github.com/smartcard-go/yubikey.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/yubikey"
    generate_completions_from_executable(bin/"yubikey", "completion")
  end

  test do
    assert_match "yubikey", shell_output("#{bin}/yubikey --help")
  end
end
