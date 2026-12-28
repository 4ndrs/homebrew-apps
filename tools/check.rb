require "digest"
require "pathname"
require "tmpdir"

def check(token, version, files, options = [])
  Dir.mktmpdir do |tmp|
    assets = Pathname(tmp)/"assets"
    assets.mkdir
    names = files + %w[LICENSE THIRD-PARTY-NOTICES.txt]
    sums = names.map do |name|
      (assets/name).write("synthetic #{name}")
      "#{Digest::SHA256.file(assets/name)}  #{name}\n"
    end
    (assets/"SHA256SUMS").write(sums.join)
    output = Pathname(tmp)/"generated"
    command = [RbConfig.ruby, "#{__dir__}/generate.rb", *options, version, assets.to_s, output.to_s]
    system(*command, exception: true)
    cask = output/"Casks/#{token}.rb"
    formula = output/"Formula/#{token}.rb"
    [cask, formula].each { |file| system(RbConfig.ruby, "-c", file.to_s, exception: true) }
    source = names.find { |name| name.end_with?("-source.tar.gz") }
    raise "wrong source digest" unless formula.read.include?(Digest::SHA256.file(assets/source).hexdigest)
    raise "wrong source URL" unless formula.read.include?("4ndrs/#{token}/releases/download/v#{version}/#{source}")
    if token == "anitrack"
      raise "wrong Slint executable license" unless formula.read.include?(%q(license "GPL-3.0-only"))
    end
    names.each do |name|
      original = (assets/name).read
      (assets/name).write("damaged")
      command[-1] = "#{tmp}/rejected"
      raise "accepted damaged #{name}" if system(*command, err: File::NULL) || File.exist?(command.last)
      (assets/name).write(original)
    end
    system(RbConfig.ruby, "#{__dir__}/definitions.rb", output.to_s, token, version, exception: true)
  end
end

check("pureviewer", "0.1.0", %w[PureViewer-0.1.0-arm64.dmg PureViewer-0.1.0-x86_64.dmg PureViewer-0.1.0-source.tar.gz])
check("anitrack", "0.4.0", %w[AniTrack-0.4.0-arm64.dmg AniTrack-0.4.0-source.tar.gz AniTrack-0.4.0-x86_64.AppImage AniTrack-0.4.0-x86_64.dmg], ["--anitrack"])

system(RbConfig.ruby, "#{__dir__}/check_purestitch.rb", exception: true)
