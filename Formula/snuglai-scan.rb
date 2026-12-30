# typed: false
# frozen_string_literal: true

# Homebrew formula for snuglai-scan.
# Lives in the tap repository: edragon12/homebrew-tap  ->  Formula/snuglai-scan.rb
# Install with:  brew install edragon12/tap/snuglai-scan
#
# Checksums below are the SHA-256 values of the v0.3.2 release archives:
#   (version is set to 0.3.2 below)
#   7e55db279b9d151c0451f44f32c2c2acbec516e1c30fa6ef383adf8cd3550ca5        sha256 of snuglai-scan_VERSION_darwin-arm64.tar.gz  (from the release SHA256SUMS)
#   459a7931c1c70935637550bee75580f8c4429968d441d73682330416fc63fe6f        sha256 of snuglai-scan_VERSION_darwin-amd64.tar.gz
#   33db1c03e8da9db19525902f0af2a18860fdcb41fc151d5daef2a7fe1d4aa674         sha256 of snuglai-scan_VERSION_linux-arm64.tar.gz
#   f9d205ab5fa019c32a9a97f521620539a40c30f00930be2729a283668be4bd89         sha256 of snuglai-scan_VERSION_linux-amd64.tar.gz
# They are filled in from the v0.3.2 release SHA256SUMS.
# This copy lives in the scanner repo for reference; the tap repo edragon12/homebrew-tap serves it.
class SnuglaiScan < Formula
  desc "Read-only, local AI risk scanner behind the Snuglai AI Risk Audit"
  homepage "https://snuglai.com/ai-risk-audit.html"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_darwin-arm64.tar.gz"
      sha256 "7e55db279b9d151c0451f44f32c2c2acbec516e1c30fa6ef383adf8cd3550ca5"
    end
    on_intel do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_darwin-amd64.tar.gz"
      sha256 "459a7931c1c70935637550bee75580f8c4429968d441d73682330416fc63fe6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_linux-arm64.tar.gz"
      sha256 "33db1c03e8da9db19525902f0af2a18860fdcb41fc151d5daef2a7fe1d4aa674"
    end
    on_intel do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_linux-amd64.tar.gz"
      sha256 "f9d205ab5fa019c32a9a97f521620539a40c30f00930be2729a283668be4bd89"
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

