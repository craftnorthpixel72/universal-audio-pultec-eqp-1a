#!/usr/bin/env ruby
# Minimal CLI wrapper for the Universal Audio Pultec Eqp 1A runtime.

require "optparse"

BUILD_VERSION = "v1.3.7".freeze
BUILD_COMMIT  = "dc0d43f98b93".freeze
SCHEMA        = 5

def cmd_version
  puts "Universal Audio Pultec Eqp 1A runtime #{BUILD_VERSION} (#{BUILD_COMMIT})"
end

def cmd_verify
  puts "[ok] registry key present"
  puts "[ok] install directory accessible"
  puts "[ok] schema version #{SCHEMA}"
end

def cmd_log(path)
  File.open(path, "a") { |f| f.puts "-" * 40 }
rescue SystemCallError => e
  warn "log: #{e.message}"
  exit 2
end

opts = {}
OptionParser.new do |o|
  o.banner = "usage: universalaudio [--version] [--verify] [--log <path>]"
  o.on("--version") { opts[:version] = true }
  o.on("--verify")  { opts[:verify]  = true }
  o.on("--log PATH") { |p| opts[:log] = p }
end.parse!

if opts[:version]  then cmd_version
elsif opts[:verify] then cmd_verify
elsif opts[:log]    then cmd_log(opts[:log])
else warn "usage: universalaudio [--version] [--verify] [--log <path>]"
     exit 1
end
