require "json"
require "open3"

def active_boxes(client)
  listing, status = Open3.capture2(client, "list", "--json", err: File::NULL)
  return [] unless status.success?

  boxes = JSON.parse(listing)
  return [] unless boxes.is_a?(Hash) && boxes["boxes"].is_a?(Array)

  boxes["boxes"].select do |box|
    box.is_a?(Hash) && %w[running starting stopping].include?(box["state"]) &&
      box["name"].is_a?(String) && box["name"].match?(/\A[a-z][a-z0-9-]{0,47}\z/)
  end.sort_by { |box| box["name"] }
rescue JSON::ParserError, Errno::ENOENT
  # Older or incomplete installations may have no working list command.
  # The signed package checks the runtime again before changing any files.
  []
end

if __FILE__ == $PROGRAM_NAME
  client = %w[/usr/local/bin/boxling /usr/local/bin/mybox].find { |path| File.executable?(path) }
  boxes = client ? active_boxes(client) : []
  unless boxes.empty?
    warn "Boxling cannot install until these boxes have stopped:"
    boxes.each { |box| warn "  #{box.fetch("name")} (#{box.fetch("state")})" }
    warn "\nStop the boxes in Boxling or run these commands, then retry the installation:"
    boxes.each { |box| warn "  #{File.basename(client)} stop #{box.fetch("name")}" }
    exit 1
  end

  if system("/usr/bin/pgrep", "-x", "Boxling|MyBox", out: File::NULL)
    abort "Boxling cannot install while the desktop app is open. Quit Boxling, then retry the installation."
  end
end
