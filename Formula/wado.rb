# SPDX-License-Identifier: Apache-2.0
class Wado < Formula
  desc "Command line tool to manage WildFly containers"
  homepage "https://github.com/hpehl/wado"
  version "0.6.12"
  license "Apache-2.0"

  on_arm do
    url "https://github.com/hpehl/wado/releases/download/v0.6.12/wado-aarch64-apple-darwin.tar.gz"
    sha256 "e467c11b5276a94570397ca496bc7c871ecb19ea76b3353440c83603ae7707a4"
  end

  on_intel do
    url "https://github.com/hpehl/wado/releases/download/v0.6.12/wado-x86_64-apple-darwin.tar.gz"
    sha256 "b423cc59bf4aba055d6508b2c733fe2e6945060f9de94d31c9001890a9e77cf2"
  end

  def install
    bin.install "wado"
    generate_completions_from_executable(bin/"wado", "completions")
  end

  test do
    system "#{bin}/wado", "--version"
  end
end
