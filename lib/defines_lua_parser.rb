require "strscan"

# Parses the subset of Lua used by "defines" files:
# Name = { key = value, Section = { ... }, }
# Values: integers, floats, quoted strings, booleans and nested tables.
class DefinesLuaParser
  class ParseError < StandardError; end

  # Whitespace, --[[ block ]] comments and -- line comments
  SKIP   = /(?:\s+|--\[\[.*?\]\]|--[^\n]*)+/m
  NAME   = /[A-Za-z_]\w*/
  NUMBER = /-?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?/
  STRING = /"(?:\\.|[^"\\\n])*"|'(?:\\.|[^'\\\n])*'/
  ESCAPES = { 'n' => "\n", 't' => "\t", 'r' => "\r" }.freeze

  def self.parse(source)
    new(source).parse
  end

  def self.parse_file(path)
    parse(File.read(path, encoding: 'bom|utf-8'))
  end

  def initialize(source)
    @source = source
  end

  # Returns e.g. { "NDefines" => { "NGame" => { "START_DATE" => "1444.11.11" } } }
  def parse
    @scanner = StringScanner.new(@source)
    result = {}
    skip
    until @scanner.eos?
      parse_assignment(result)
      separator
    end
    result
  end

  private

  def parse_assignment(table)
    key = token(NAME) or error('expected a name')
    token(/=/) or error("expected '=' after #{key}")
    table[key] = parse_value # duplicate keys: last one wins, as in Lua
  end

  def parse_value
    if token(/\{/)
      parse_table
    elsif (number = token(NUMBER))
      number.match?(/[.eE]/) ? Float(number.sub(/\.(?!\d)/, '.0')) : Integer(number, 10)
    elsif (string = token(STRING))
      unescape(string[1...-1])
    elsif (word = token(/(?:true|false)\b/))
      word == 'true'
    else
      error('expected a value')
    end
  end

  def parse_table
    table = {}
    until token(/\}/)
      parse_assignment(table)
      next if separator

      token(/\}/) or error("expected ',', ';' or '}'")
      break
    end
    table
  end

  def separator
    token(/[,;]/)
  end

  # Matches a pattern, then skips any trailing whitespace and comments.
  def token(pattern)
    text = @scanner.scan(pattern) or return
    skip
    text
  end

  def skip
    @scanner.skip(SKIP)
  end

  def unescape(string)
    string.gsub(/\\(.)/) { ESCAPES.fetch($1, $1) }
  end

  def error(message)
    line = @scanner.string.byteslice(0, @scanner.pos).count("\n") + 1
    raise ParseError, "line #{line}: #{message}, got #{@scanner.peek(20).inspect}"
  end
end
