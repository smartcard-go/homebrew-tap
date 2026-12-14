class SshSkProvider < Formula
  desc "OpenSSH Security Key provider (SSH_SK_PROVIDER) for FIDO2 over USB HID and NFC"
  homepage "https://github.com/smartcard-go/ssh-sk-provider"
  head "https://github.com/smartcard-go/ssh-sk-provider.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    lib_ext = OS.mac? ? "dylib" : "so"
    system "go", "build", "-buildmode=c-shared", "-o", "libssh_sk_provider.#{lib_ext}", "./cmd/ssh-sk-provider"
    lib.install "libssh_sk_provider.#{lib_ext}"
  end

  def caveats
    lib_ext = OS.mac? ? "dylib" : "so"
    <<~EOS
      Use with OpenSSH via:
        export SSH_SK_PROVIDER=#{opt_lib}/libssh_sk_provider.#{lib_ext}
      Or in ~/.ssh/config:
        SecurityKeyProvider #{opt_lib}/libssh_sk_provider.#{lib_ext}
    EOS
  end

  test do
    lib_ext = OS.mac? ? "dylib" : "so"
    assert_predicate lib/"libssh_sk_provider.#{lib_ext}", :exist?
  end
end
