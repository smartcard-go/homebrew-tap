class YubikeyPkcs11 < Formula
  desc "PKCS#11 v3.2 module for YubiKey PIV (RSA, ECDSA, Ed25519, X25519, ML-DSA, ML-KEM)"
  homepage "https://github.com/smartcard-go/yubikey-pkcs11"
  head "https://github.com/smartcard-go/yubikey-pkcs11.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    lib_ext = OS.mac? ? "dylib" : "so"
    system "go", "build", "-buildmode=c-shared", "-o", "yubikey_pkcs11.#{lib_ext}", "./cmd/yubikey-pkcs11"
    lib.install "yubikey_pkcs11.#{lib_ext}"
    (share/"p11-kit/modules").install "yubikey-pkcs11.module"
  end

  def caveats
    lib_ext = OS.mac? ? "dylib" : "so"
    <<~EOS
      PKCS#11 module installed at:
        #{opt_lib}/yubikey_pkcs11.#{lib_ext}

      p11-kit module descriptor installed at:
        #{opt_share}/p11-kit/modules/yubikey-pkcs11.module
    EOS
  end

  test do
    lib_ext = OS.mac? ? "dylib" : "so"
    assert_predicate lib/"yubikey_pkcs11.#{lib_ext}", :exist?
  end
end
