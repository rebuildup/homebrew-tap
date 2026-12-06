# typed: false
# frozen_string_literal: true

class SkillGraph < Formula
  desc "Agent Skills discovery and recommendation CLI with runtime hooks"
  homepage "https://github.com/rebuildup/skill-graph"
  version "0.6.0"

  on_macos do
    on_intel do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-x86_64-apple-darwin.tar.gz"
      sha256 "fa8d326a2d544873f182571e1a0d306d2457f6dedb824d895743e138798b4e2a"
    end
    on_arm do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-aarch64-apple-darwin.tar.gz"
      sha256 "0bfe893902473dbad78b6ef0cff86d552959e40fcdd9846bbfef312001625730"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87a6cff463fde52b26068d0b2a839bfeccf80372981a6512e2841ff1e35fe07f"
    end
    on_arm do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7f355a1195c08addb013305b4552d2816e33f087aa2bd440d78631f23a250baf"
    end
  end

  def install
    bin.install "skill-graph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skill-graph --version")
  end
end
