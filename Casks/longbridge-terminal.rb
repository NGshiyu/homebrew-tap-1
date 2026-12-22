cask "longbridge-terminal" do
  version "0.35.0"

  on_arm do
    url "https://github.com/longbridge/longbridge-terminal/releases/download/v0.35.0/longbridge-terminal-darwin-arm64.tar.gz"
    sha256 "660732d5241a1d9df398be2c4f12e49745bb80c97e418543f201e6c4a46d975e"
  end

  on_intel do
    url "https://github.com/longbridge/longbridge-terminal/releases/download/v0.35.0/longbridge-terminal-darwin-amd64.tar.gz"
    sha256 "aa225433716d08935160d333090c729227b4abe562426cbe458aa498dd6522bd"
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
