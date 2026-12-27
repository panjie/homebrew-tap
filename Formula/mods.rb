class Mods < Formula
  desc "AI agent for your terminal"
  homepage "https://github.com/panjie/mods"
  version "5.5.0"
  license "MIT"
  head "https://github.com/panjie/mods.git", branch: "main" do
    depends_on "go" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/panjie/mods/releases/download/v5.5.0/mods_5.5.0_Darwin_arm64.tar.gz"
      sha256 "2b2ba943005e2141452b33739ace13317729974cf0654aa0cdf3f7da29810a23"
    end
    on_intel do
      url "https://github.com/panjie/mods/releases/download/v5.5.0/mods_5.5.0_Darwin_x86_64.tar.gz"
      sha256 "2f62b69fe5887e6f866f777b43ccf7336f101abae6f259b73dbef8f2f6bae359"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/panjie/mods/releases/download/v5.5.0/mods_5.5.0_Linux_arm64.tar.gz"
      sha256 "51968622f579b8779677dac4fe4bf6f0ef1c70869bba27b71fa8ea39c959121b"
    end
    on_intel do
      url "https://github.com/panjie/mods/releases/download/v5.5.0/mods_5.5.0_Linux_x86_64.tar.gz"
      sha256 "e2bcba4c3486189d7744cfbb58bbb7e617588cc19b3ac4aadeb6778df3f911be"
    end
  end

  def install
    if build.head?
      ldflags = "-s -w -X main.Version=v#{version}"
      system "go", "build", "-trimpath", "-ldflags=#{ldflags}", "-o", bin/"mods", "."
    else
      bin.install "mods"
    end
    generate_completions_from_executable(bin/"mods", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/mods --version")
  end
end
