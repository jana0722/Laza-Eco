from appium import webdriver
from appium.options.android import UiAutomator2Options
from appium.webdriver.common.appiumby import AppiumBy
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
import time

options = UiAutomator2Options()
options.platform_name = 'Android'
options.automation_name = 'UiAutomator2'
options.device_name = 'emulator-5554'
options.app_package = 'com.example.hello_world_app'
options.app_activity = '.MainActivity'

driver = webdriver.Remote('http://localhost:4723', options=options)

try:
    wait = WebDriverWait(driver, 10)
    
    # Assume logged in or Auth persistence
    # 1. Tap Product
    # Finding first element in grid
    product = wait.until(EC.presence_of_element_located((AppiumBy.XPATH, '(//android.widget.ImageView)[1]')))
    product.click()

    # 2. Add to Cart
    add_btn = wait.until(EC.presence_of_element_located((AppiumBy.ACCESSIBILITY_ID, 'Add to Cart')))
    add_btn.click()
    
    # 3. Go to Cart
    cart_icon = driver.find_element(AppiumBy.ID, 'shopping_bag_outlined') # If ID mapped, else XPath
    cart_icon.click()
    
    # 4. Assert Item in Cart
    cart_item = wait.until(EC.presence_of_element_located((AppiumBy.XPATH, '//android.view.View[contains(@content-desc, "$")]')))
    assert cart_item.is_displayed()
    
    print("Cart Test Passed!")

except Exception as e:
    print(f"Test Failed: {e}")
    driver.save_screenshot('../docs/results/cart_fail.png')
finally:
    driver.quit()
