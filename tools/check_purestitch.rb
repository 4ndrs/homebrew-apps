# Exercise the CLI-only formula without installing Homebrew dependencies.
require "fileutils"
require "tmpdir"

class Formula
  def self.desc(*) = nil
  def self.homepage(*) = nil
  def self.url(*) = nil
  def self.sha256(*) = nil
  def self.license(*) = nil
  def self.test = nil
  def self.depends_on(dep) = (@dependencies ||= []) << dep
  def self.dependencies = @dependencies

  def std_cargo_args = ["--locked"]
  def pkgshare = Share.new

  def system(*args)
    raise "expected locked offline Cargo" unless args == ["cargo", "install", "--locked", "--offline"]
    File.write("pstitch", "binary")
  end

  class Share
    def install(file)
      FileUtils.mkdir_p("share/purestitch")
      FileUtils.cp(file, "share/purestitch")
    end
  end
end

require_relative "../Formula/purestitch"

Dir.mktmpdir do |tmp|
  Dir.chdir(tmp) do
    File.write("pstitch-helper.js", "synthetic")
    Purestitch.new.install
    raise unless File.exist?("pstitch") && File.read("share/purestitch/pstitch-helper.js") == "synthetic"
    raise unless Purestitch.dependencies.include?("ffmpeg")
    raise unless Purestitch.dependencies.include?({"rust" => :build})
  end
end
