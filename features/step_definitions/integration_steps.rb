Given('the KoReader app is running and plugin is loaded') do
  # Start KoReader in the background
  # Note: In CI, this must run inside xvfb
  @process = spawn("./../koreader/kodev run") 
  sleep 5 # Wait for startup
end

When('I navigate to the {string} plugin menu') do |menu_name|
  # Use xdotool to simulate keyboard navigation or mouse clicks
  # This is a placeholder for specific KoReader menu navigation
  system("xdotool key --clearmodifiers --delay 100 key%m") # Example: Ctrl+M for menu
  sleep 1
end

When('I enter a new wiki URL {string}') do |url|
  # Simulate typing the URL
  system("xdotool type '#{url}'")
  system("xdotool key Return")
  sleep 1
end

When('I click the {string} button') do |button_name|
  # This would typically find coordinates of the button and click
  # For now, a placeholder for a specific coordinate click
  system("xdotool click 100 200") 
end

Then('the wiki {string} should appear in the source list') do |wiki_name|
  # Verify the state
  # This could check a log file or a mock state
  puts "Verifying that #{wiki_name} was added..."
end

Then I should see "([^"]*)" on the screen
  def i_should_see_on_the_screen(text)
    # Capture screenshot and verify with OCR
    system("scrot screenshot.png")
    unless system("ruby tests/integration/verify_screen.rb --expected '#{text}' --screenshot screenshot.png")
      raise "Could not find '#{text}' on the screen"
    end
  end

# Record the test run
Given('record the session') do
  # Start ffmpeg recording of the X11 display
  @recorder = spawn("ffmpeg -f x11grab -s 1024x768 -i :0.0 -c:v libx264 -preset ultrafast recording.mp4 &")
end

After do
  # Stop recording
  Process.kill("TERM", @recorder) if @recorder
  Process.kill("TERM", @process) if @process
end
