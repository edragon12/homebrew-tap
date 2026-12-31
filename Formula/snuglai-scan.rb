# typed: false
# frozen_string_literal: true

# Homebrew formula for snuglai-scan.
# Lives in the tap repository: edragon12/homebrew-tap  ->  Formula/snuglai-scan.rb
# Install with:  brew install edragon12/tap/snuglai-scan
#
# Checksums below are the SHA-256 values of the v0.3.4 release archives:
#   (version is set to 0.3.4 below)
#   a70306abb73cd38762107cb68f46e25dabff46259d53f85b15e39db434caa963        sha256 of snuglai-scan_VERSION_darwin-arm64.tar.gz  (from the release SHA256SUMS)
#   27a670cf9bebdf7dc7d7719f2b7f7a747d05390eca24a7d6213cbde1508886d5        sha256 of snuglai-scan_VERSION_darwin-amd64.tar.gz
#   bee15659b74b0814100f8a6e403a02a29044cfe535bbf3526336322c1b64c822         sha256 of snuglai-scan_VERSION_linux-arm64.tar.gz
#   186e69a6d0665bbbdc8d5fd507287b700a72367e9156ce1130944a8f10a37cd1         sha256 of snuglai-scan_VERSION_linux-amd64.tar.gz
# They are filled in from the v0.3.4 release SHA256SUMS.
# This copy lives in the scanner repo for reference; the tap repo edragon12/homebrew-tap serves it.
class SnuglaiScan < Formula
  desc "Read-only, local AI risk scanner behind the Snuglai AI Risk Audit"
  homepage "https://snuglai.com/ai-risk-audit.html"
  version "0.3.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_darwin-arm64.tar.gz"
      sha256 "a70306abb73cd38762107cb68f46e25dabff46259d53f85b15e39db434caa963"
    end
    on_intel do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_darwin-amd64.tar.gz"
      sha256 "27a670cf9bebdf7dc7d7719f2b7f7a747d05390eca24a7d6213cbde1508886d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_linux-arm64.tar.gz"
      sha256 "bee15659b74b0814100f8a6e403a02a29044cfe535bbf3526336322c1b64c822"
    end
    on_intel do
      url "https://github.com/edragon12/snuglai-scan/releases/download/v#{version}/snuglai-scan_#{version}_linux-amd64.tar.gz"
      sha256 "186e69a6d0665bbbdc8d5fd507287b700a72367e9156ce1130944a8f10a37cd1"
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

