class Pdf < Formula
  desc "Pure-Go ISO 32000-2 PDF CLI for inspecting, editing, encrypting, and signing PDFs"
  homepage "https://github.com/smartcard-go/pdf"
  head "https://github.com/smartcard-go/pdf.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/pdf"
    generate_completions_from_executable(bin/"pdf", "completion")
  end

  test do
    assert_match "pdf", shell_output("#{bin}/pdf --help")
  end
end
