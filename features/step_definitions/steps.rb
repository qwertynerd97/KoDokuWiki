Given('the DokuWiki plugin is initialized') do
  # do nothing
end

When('the {string} display is requested') do |string|
  @response = `luajit -e 'local m = require("dokuwiki_client"); print(m.display_hello_world())'`
  @response = @response.strip
end

Then('the response should contain {string}') do |expected_string|
  unless @response.include?(expected_string)
    raise "Expected #{@response} to contain #{expected_string}"
  end
end
