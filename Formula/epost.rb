class Epost < Formula
  desc "SMTP email CLI with S/MIME signing and encryption via PIV smartcards"
  homepage "https://github.com/smartcard-go/epost"
  head "https://github.com/smartcard-go/epost.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "."
    generate_completions_from_executable(bin/"epost", "completion")
  end

  test do
    assert_match "epost", shell_output("#{bin}/epost --help")
  end
end
