class Fido2 < Formula
  desc "Vendor-neutral FIDO2 / CTAP 2.0-2.3 CLI over USB HID and NFC"
  homepage "https://github.com/smartcard-go/fido2"
  head "https://github.com/smartcard-go/fido2.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "."
    generate_completions_from_executable(bin/"fido2", "completion")
  end

  test do
    assert_match "fido2", shell_output("#{bin}/fido2 --help")
  end
end
