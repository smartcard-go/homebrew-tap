class AgePluginPiv < Formula
  desc "age encryption plugin for NIST SP 800-73-5 PIV smartcards"
  homepage "https://github.com/smartcard-go/age-plugin-piv"
  head "https://github.com/smartcard-go/age-plugin-piv.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/age-plugin-piv"
    generate_completions_from_executable(bin/"age-plugin-piv", "completion")
  end

  test do
    assert_match "age-plugin-piv", shell_output("#{bin}/age-plugin-piv --help")
  end
end
