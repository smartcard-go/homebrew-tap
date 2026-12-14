class Piv < Formula
  desc "NIST SP 800-73-5 PIV smartcard CLI (vendor-neutral, cgo-free)"
  homepage "https://github.com/smartcard-go/piv"
  head "https://github.com/smartcard-go/piv.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/piv"
    generate_completions_from_executable(bin/"piv", "completion")
  end

  test do
    assert_match "piv", shell_output("#{bin}/piv --help")
  end
end
