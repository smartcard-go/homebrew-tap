class PivPkcs11 < Formula
  desc "Vendor-neutral PKCS#11 v3.2 module for any NIST SP 800-73-5 PIV smartcard"
  homepage "https://github.com/smartcard-go/piv-pkcs11"
  head "https://github.com/smartcard-go/piv-pkcs11.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    lib_ext = OS.mac? ? "dylib" : "so"
    system "go", "build", "-buildmode=c-shared", "-o", "piv_pkcs11.#{lib_ext}", "./cmd/piv-pkcs11"
    lib.install "piv_pkcs11.#{lib_ext}"
    (share/"p11-kit/modules").install "piv-pkcs11.module"
  end

  def caveats
    lib_ext = OS.mac? ? "dylib" : "so"
    <<~EOS
      PKCS#11 module installed at:
        #{opt_lib}/piv_pkcs11.#{lib_ext}

      p11-kit module descriptor installed at:
        #{opt_share}/p11-kit/modules/piv-pkcs11.module
    EOS
  end

  test do
    lib_ext = OS.mac? ? "dylib" : "so"
    assert_predicate lib/"piv_pkcs11.#{lib_ext}", :exist?
  end
end
