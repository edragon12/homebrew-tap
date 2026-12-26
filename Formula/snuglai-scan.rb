# typed: false
# frozen_string_literal: true

# Homebrew formula for snuglai-scan.
# Lives in the tap repository: edragon12/homebrew-tap  ->  Formula/snuglai-scan.rb
# Install with:  brew install edragon12/tap/snuglai-scan
#
# Checksums below are the SHA-256 values of the v0.3.0 release archives:
#   (version is set to 0.3.0 below)
#   a7dadc31be68546e93540926ecaba3f30c9f7d705bfe4b5622fa2c427e250427        sha256 of snuglai-scan_VERSION_darwin-arm64.tar.gz  (from the release SHA256SUMS)
#   bb2b25ec20d8e92995c639e37a865b74d61bcfeaa719e3f94ec5d2dc6d33d28a        sha256 of snuglai-scan_VERSION_darwin-amd64.tar.gz
#   fcb8a0cd76beb9e6ef7aff20c1964fa719d9478e71c6ecb94521f16aa609d389         sha256 of snuglai-scan_VERSION_linux-arm64.tar.gz
#   c2a7d5d3b449ff92b36318489b334d9871a6cdfd520a7b06c7daaf2324a0c480         sha256 of snuglai-scan_VERSION_linux-amd64.tar.gz
# They are filled in from the v0.3.0 release SHA256SUMS.
# This copy lives in the scanner repo for reference; the tap repo edragon12/homebrew-tap serves it.
class SnuglaiScan < Formula
  desc "Read-only, local AI risk scanner behind the Snuglai AI Risk Audit"
  homepage "https://snuglai.com/ai-risk-audit.html"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_darwin-arm64.tar.gz"
      sha256 "a7dadc31be68546e93540926ecaba3f30c9f7d705bfe4b5622fa2c427e250427"
    end
    on_intel do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_darwin-amd64.tar.gz"
      sha256 "bb2b25ec20d8e92995c639e37a865b74d61bcfeaa719e3f94ec5d2dc6d33d28a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_linux-arm64.tar.gz"
      sha256 "fcb8a0cd76beb9e6ef7aff20c1964fa719d9478e71c6ecb94521f16aa609d389"
    end
    on_intel do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_linux-amd64.tar.gz"
      sha256 "c2a7d5d3b449ff92b36318489b334d9871a6cdfd520a7b06c7daaf2324a0c480"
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

