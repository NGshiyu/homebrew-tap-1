cask "longbridge-terminal" do
  version "0.34.1"

  on_arm do
    url "https://github.com/longbridge/longbridge-terminal/releases/download/v0.34.1/longbridge-terminal-darwin-arm64.tar.gz"
    sha256 "749c9c7c1c72ede8143ec9f1cedbec90586f6d48f55dc8b728e5e21ed814934f"
  end

  on_intel do
    url "https://github.com/longbridge/longbridge-terminal/releases/download/v0.34.1/longbridge-terminal-darwin-amd64.tar.gz"
    sha256 "9904cf0d2cc0db50c883f3d74db08b52b615e34def77ca0f952ca897408e2795"
  end

  desc "Longbridge Terminal CLI for US and HK stock market data and trading"
  homepage "https://github.com/longbridge/longbridge-terminal"

  binary "longbridge"

  postflight do
    system_command "/usr/bin/xattr",
      args: ["-dr", "com.apple.quarantine", staged_path]
  end

  caveats <<~EOS
    Get started by running:
      longbridge -h
  EOS
end
