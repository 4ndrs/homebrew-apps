require "digest"
require "fileutils"
require "pathname"
require "tmpdir"

Dir.mktmpdir do |tmp|
  assets = Pathname(tmp)/"assets"
  assets.mkdir
  names = %w[PureViewer-0.1.0-arm64.dmg PureViewer-0.1.0-x86_64.dmg PureViewer-0.1.0-source.tar.gz LICENSE THIRD-PARTY-NOTICES.txt]
  sums = names.map do |name|
    (assets/name).write("synthetic #{name}")
    "#{Digest::SHA256.file(assets/name)}  #{name}\n"
  end
  (assets/"SHA256SUMS").write(sums.join)
  output = Pathname(tmp)/"generated"
  command = [RbConfig.ruby, "#{__dir__}/generate.rb", "0.1.0", assets.to_s, output.to_s]
  system(*command, exception: true)
  cask = output/"Casks/pureviewer.rb"
  formula = output/"Formula/pureviewer.rb"
  [cask, formula].each { |file| system(RbConfig.ruby, "-c", file.to_s, exception: true) }
  [cask, cask, formula].each_with_index do |file, index|
    raise "wrong digest" unless file.read.include?(sums[index].split.first)
  end
  system(RbConfig.ruby, "#{__dir__}/definitions.rb", output.to_s, exception: true)
  (assets/names.first).write("damaged")
  command[-1] = "#{tmp}/rejected"
  raise "accepted damaged asset" if system(*command) || File.exist?(command.last)
end
