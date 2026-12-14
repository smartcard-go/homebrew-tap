class Vpcd < Formula
  desc "Virtual smart card (ifd-vpcd) mTLS bridge, PIV APDU policy filter, and PC/SC relay"
  homepage "https://github.com/smartcard-go/vpcd"
  head "https://github.com/smartcard-go/vpcd.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/vpcd"
    generate_completions_from_executable(bin/"vpcd", "completion")
  end

  test do
    assert_match "vpcd", shell_output("#{bin}/vpcd --help")
  end
end
