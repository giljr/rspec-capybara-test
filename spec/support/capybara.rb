# frozen_string_literal: true

require 'capybara/rspec'
require 'selenium/webdriver'

# ======================================================
# Headless Firefox driver
# ======================================================

Capybara.register_driver :headless_firefox do |app|
  options = Selenium::WebDriver::Firefox::Options.new
  options.args << '--headless'
  options.args << '--disable-gpu'
  options.args << '--no-sandbox'
  options.args << '--window-size=1400,1400'

  Capybara::Selenium::Driver.new(app, browser: :firefox, options: options)
end

# ======================================================
# Headless Chrome driver
# ======================================================

Capybara.register_driver :headless_chrome do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.args << '--headless'
  options.args << '--disable-gpu'
  options.args << '--no-sandbox'
  options.args << '--disable-dev-shm-usage'
  options.args << '--window-size=1400,1400'

  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
end

# ======================================================
# AUTO-FALLBACK (Firefox → Chrome)
# ======================================================

def choose_js_driver
  begin
    Selenium::WebDriver.for(:firefox).quit
    puts "👉 Using: headless_firefox"
    :headless_firefox
  rescue StandardError => e
    puts "⚠️ Firefox unavailable: #{e.class} → switching to Chrome"
    :headless_chrome
  end
end

Capybara.javascript_driver = choose_js_driver

# ======================================================
# Capybara defaults
# ======================================================

Capybara.default_max_wait_time = 5
Capybara.server = :puma, { Silent: true }

# ❗ LOCALHOST — nunca 0.0.0.0 em testes locais
Capybara.server_host = "127.0.0.1"

Capybara.always_include_port = true
