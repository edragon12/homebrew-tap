# typed: false
# frozen_string_literal: true

# Homebrew formula for snuglai-scan.
# Lives in the tap repository: edragon12/homebrew-tap  ->  Formula/snuglai-scan.rb
# Install with:  brew install edragon12/tap/snuglai-scan
#
# Checksums below are the SHA-256 values of the v0.3.1 release archives:
#   (version is set to 0.3.1 below)
#   8e016432948f7ffc7828306779cf03bb09f7951d00b244a58889db2523669ddd        sha256 of snuglai-scan_VERSION_darwin-arm64.tar.gz  (from the release SHA256SUMS)
#   e32fdc74264d91e5de75aced39fcd7fa60da8d778032bab53fdd27f244908e05        sha256 of snuglai-scan_VERSION_darwin-amd64.tar.gz
#   98e7d8e3913ad1ca7e2a4119c2f78d91968261d8c206ac438db29ce1da4b86a2         sha256 of snuglai-scan_VERSION_linux-arm64.tar.gz
#   f15c5d91d49523de5099b6defad3b0eaab9319ac2388cd774b3869a8fc549af6         sha256 of snuglai-scan_VERSION_linux-amd64.tar.gz
# They are filled in from the v0.3.1 release SHA256SUMS.
# This copy lives in the scanner repo for reference; the tap repo edragon12/homebrew-tap serves it.
class SnuglaiScan < Formula
  desc "Read-only, local AI risk scanner behind the Snuglai AI Risk Audit"
  homepage "https://snuglai.com/ai-risk-audit.html"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_darwin-arm64.tar.gz"
      sha256 "8e016432948f7ffc7828306779cf03bb09f7951d00b244a58889db2523669ddd"
    end
    on_intel do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_darwin-amd64.tar.gz"
      sha256 "e32fdc74264d91e5de75aced39fcd7fa60da8d778032bab53fdd27f244908e05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_linux-arm64.tar.gz"
      sha256 "98e7d8e3913ad1ca7e2a4119c2f78d91968261d8c206ac438db29ce1da4b86a2"
    end
    on_intel do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_linux-amd64.tar.gz"
      sha256 "f15c5d91d49523de5099b6defad3b0eaab9319ac2388cd774b3869a8fc549af6"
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

