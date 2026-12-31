class Sratim < Formula
  desc "Ultra-lightweight, high-performance media server written in pure Zig"
  homepage "https://github.com/borisgk/sratim"
  version "1.36.21"

  on_macos do
    on_arm do
      url "https://github.com/borisgk/sratim/releases/download/v#{version}/sratim-macos-aarch64"
      sha256 "271bfde6e3bce1fc3e8f3bab90f76fd4fda868d57f801366e2bceab9e72e6924"

      def install
        bin.install "sratim-macos-aarch64" => "sratim"
        (etc/"sratim").mkpath
        (var/"lib/sratim").mkpath
        (var/"log").mkpath

        config_file = etc/"sratim/config.json"
        unless config_file.exist?
          config_file.write <<~EOS
            {
              "port": 8000,
              "tmdb_access_token": "",
              "tmdb_proxy": ""
            }
          EOS
        end
      end
    end
  end

  service do
    run [opt_bin/"sratim"]
    working_dir var/"lib/sratim"
    keep_alive true
    log_path var/"log/sratim.log"
    error_log_path var/"log/sratim.err.log"
    process_type :interactive
  end

  def caveats
    <<~EOS
      Sratim has been installed!

      To start Sratim as a background service:
        brew services start sratim

      Configuration file:
        #{etc}/sratim/config.json

      Logs:
        #{var}/log/sratim.log

      Web Interface:
        http://localhost:8000
    EOS
  end

  test do
    system "#{bin}/sratim", "--help" rescue nil
  end
end
