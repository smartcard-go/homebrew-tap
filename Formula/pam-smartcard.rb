class PamSmartcard < Formula
  desc "Cross-platform Linux & macOS PAM module (C99 shim + Go daemon + CLI) for FIDO2 and PIV"
  homepage "https://github.com/smartcard-go/pam-smartcard"
  head "https://github.com/smartcard-go/pam-smartcard.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    system "make", "build"
    lib.install "pam_smartcard.so"
    sbin.install "pam-smartcardd"
    bin.install "pam-smartcard"
    pkgshare.install "packaging"
    generate_completions_from_executable(bin/"pam-smartcard", "completion")
  end

  def caveats
    <<~EOS
      PAM module installed at:
        #{opt_lib}/pam_smartcard.so

      Daemon installed at:
        #{opt_sbin}/pam-smartcardd

      Sample systemd / launchd units are in:
        #{opt_pkgshare}/packaging
    EOS
  end

  test do
    assert_match "pam-smartcard", shell_output("#{bin}/pam-smartcard --help")
    assert_predicate lib/"pam_smartcard.so", :exist?
  end
end
