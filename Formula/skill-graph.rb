# typed: false
# frozen_string_literal: true

class SkillGraph < Formula
  desc "Agent Skills discovery and recommendation CLI with runtime hooks"
  homepage "https://github.com/rebuildup/skill-graph"
  version "1.0.0"

  on_macos do
    on_intel do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-x86_64-apple-darwin.tar.gz"
      sha256 "c371f2026672c3380f75722225653b62112cdf7ae248ffa53863206fc4ff7"
    end
    on_arm do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-aarch64-apple-darwin.tar.gz"
      sha256 "87f371a39332cbceb5f2ce0cbdd6ccdf0c48991125088c604b3640293d5cd47a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0b1c067bd6451784b701da1a59435315d0b9c4e19742a9bd1cf94958a6d9aa3"
    end
    on_arm do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3488c52b332913666575c3ce94f8cf9ac7b4544fd02fb8712d108de0928c7a02"
    end
  end

  def install
    bin.install "skill-graph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skill-graph --version")
  end
end
