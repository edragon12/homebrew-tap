# typed: false
# frozen_string_literal: true

# Homebrew formula for snuglai-scan.
# Lives in the tap repository: edragon12/homebrew-tap  ->  Formula/snuglai-scan.rb
# Install with:  brew install edragon12/tap/snuglai-scan
#
# Checksums below are the SHA-256 values of the v0.3.3 release archives:
#   (version is set to 0.3.3 below)
#   95c8c5eb339cc8ff879421e4fdb37736e35cf65e09427dfdc41a385ca1d9e91d        sha256 of snuglai-scan_VERSION_darwin-arm64.tar.gz  (from the release SHA256SUMS)
#   4ba144e759cf3acadab2ae93f3443dd6dc20d6f6d95fb5205d2ef7e54e04eda0        sha256 of snuglai-scan_VERSION_darwin-amd64.tar.gz
#   4f83e0c2125fbeba7d2d428ace93a9c8027708f9647d44611313923ca0c4942a         sha256 of snuglai-scan_VERSION_linux-arm64.tar.gz
#   26e582acfb679adc3bb839c6d9ab5164fa9e30650a82bff80bf0ff1df7a50a46         sha256 of snuglai-scan_VERSION_linux-amd64.tar.gz
# They are filled in from the v0.3.3 release SHA256SUMS.
# This copy lives in the scanner repo for reference; the tap repo edragon12/homebrew-tap serves it.
class SnuglaiScan < Formula
  desc "Read-only, local AI risk scanner behind the Snuglai AI Risk Audit"
  homepage "https://snuglai.com/ai-risk-audit.html"
  version "0.3.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_darwin-arm64.tar.gz"
      sha256 "95c8c5eb339cc8ff879421e4fdb37736e35cf65e09427dfdc41a385ca1d9e91d"
    end
    on_intel do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_darwin-amd64.tar.gz"
      sha256 "4ba144e759cf3acadab2ae93f3443dd6dc20d6f6d95fb5205d2ef7e54e04eda0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_linux-arm64.tar.gz"
      sha256 "4f83e0c2125fbeba7d2d428ace93a9c8027708f9647d44611313923ca0c4942a"
    end
    on_intel do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_linux-amd64.tar.gz"
      sha256 "26e582acfb679adc3bb839c6d9ab5164fa9e30650a82bff80bf0ff1df7a50a46"
    end
  end

  def install
    bin.install "snuglai-scan"
  end

  def caveats
    <<~EOS
      snuglai-scan is read-only and sends no telemetry.
      Run it as your normal user (not root):
        snuglai-scan --out ~/snuglai-report
      Reports list hostnames, usernames and file paths. Treat them as confidential.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snuglai-scan --version")
    # Scan a throwaway home directory so the test never reads the real user's files.
    (testpath/"home").mkpath
    system bin/"snuglai-scan", "--home", testpath/"home", "--no-probe", "--no-docker",
           "--quiet", "--json-only", "--out", testpath/"report"
    assert_predicate testpath/"report", :directory?
  end
end

