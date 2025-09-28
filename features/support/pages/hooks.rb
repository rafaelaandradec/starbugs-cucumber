require_relative 'home'
require_relative 'checkout'
require_relative 'components'
require_relative 'order'


Before do
    @home = HomePage.new
    @checkout = CheckoutPage.new
    @popup = Popup.new
    @order = OrderPage.new
end

After do |scenario|
    screenshot = page.save_screenshot("logs/screenshots/#{scenario.__id__}.png")
    attach(screenshot, "image/png", "Screenshot")

    # if(scenario.failed?)
    #     screenshot = page.save_screenshot("logs/screenshots/#{scenario.__id__}.png")
    #     attach(screenshot, "image/png", "Screenshot")
    # end
end