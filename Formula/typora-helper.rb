class TyporaHelper < Formula
  desc "Local filesystem helper for typora-community-plugin (macOS)"
  homepage "https://github.com/typora-community-plugin/typora-macos-helper"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/typora-community-plugin/typora-macos-helper/releases/download/v0.1.0/typora-helper-0.1.0-darwin-arm64.tar.gz"
    sha256 "a0d3417c715eafe3e1a861ddc14027e6291f9a21ed0874c9578625692a4ea0e8"
  else
    url "https://github.com/typora-community-plugin/typora-macos-helper/releases/download/v0.1.0/typora-helper-0.1.0-darwin-x64.tar.gz"
    sha256 "d1e40ff4434c7046acf83c517d320054925d871aa9963b98d16d544f91d3f796"
  end

  depends_on macos: :ventura

  def install
    bin.install "typora-helper"
  end

  # Optional zero-prompt mode: `brew services start typora-helper`.
  # The Typora plugin then never spawns the helper itself, so Typora shows no
  # approval dialog at all. Without this, the helper is started on demand and
  # Typora asks once per launch.
  service do
    run [
      opt_bin/"typora-helper", "serve",
      "--data-dir", "#{Dir.home}/Library/Application Support/abnerworks.Typora/plugins/_helper",
      "--idle-timeout", "0"
    ]
    process_type :background
    keep_alive false
  end

  test do
    assert_match "protocol", shell_output("#{bin}/typora-helper --version")
  end
end
