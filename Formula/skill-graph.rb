# typed: false
# frozen_string_literal: true

class SkillGraph < Formula
  desc "Agent Skills discovery and recommendation CLI with runtime hooks"
  homepage "https://github.com/rebuildup/skill-graph"
  version "1.0.1"

  on_macos do
    on_intel do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-x86_64-apple-darwin.tar.gz"
      sha256 "016d1dec1415b3d9e632714c050a22b581fc264a4477413fa3157fafd1f22cff"
    end
    on_arm do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-aarch64-apple-darwin.tar.gz"
      sha256 "e1cfcb35f56822092fdd92fd5d582b60296a4a2d957010cb0bfe525041b870c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63368d9e6898608599560fff562d1c1c7f0f8fd465180105f235cff6c929fb33"
    end
    on_arm do
      url "https://github.com/rebuildup/skill-graph/releases/download/v#{version}/skill-graph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a31fe0405152b0a0968aa56e80376336ce1ab6dd1b0c977115ac1dfd94315fe5"
    end
  end

  def install
    bin.install "skill-graph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skill-graph --version")
  end
end
