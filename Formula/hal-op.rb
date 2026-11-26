# SPDX-License-Identifier: Apache-2.0
class HalOp < Formula
  desc "Standalone server for halOP, the HAL management console for WildFly"
  homepage "https://hal.github.io/foundation/"
  url "https://github.com/hal/foundation/releases/download/v0.6.6/hal-op-0.6.6-macos"
  version "0.6.6"
  sha256 "70feb699ff53fc09ba6f9d9d80c8bc3a111452bd78a41050b65367a305841db9"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "hal-op-#{version}-macos" => "hal-op"
  end

  test do
    port = free_port
    pid = spawn bin/"hal-op", "-Dquarkus.http.port=#{port}"
    sleep 3
    assert_match "<html", shell_output("curl -fsS http://localhost:#{port}/")
  ensure
    Process.kill("TERM", pid)
    Process.wait(pid)
  end
end
