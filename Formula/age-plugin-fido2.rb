class AgePluginFido2 < Formula
  desc "Post-quantum age encryption plugin using FIDO2 CTAP2 hmac-secret and ML-KEM-768"
  homepage "https://github.com/smartcard-go/age-plugin-fido2"
  head "https://github.com/smartcard-go/age-plugin-fido2.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/age-plugin-fido2"
    generate_completions_from_executable(bin/"age-plugin-fido2", "completion")
  end

  test do
    assert_match "age-plugin-fido2", shell_output("#{bin}/age-plugin-fido2 --help")
  end
end
