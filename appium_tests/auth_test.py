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
# options.app = '/path/to/app.apk' # Optional if installed

driver = webdriver.Remote('http://localhost:4723', options=options)

try:
    wait = WebDriverWait(driver, 10)
    
    # 1. Get Started
    get_started_btn = wait.until(EC.presence_of_element_located((AppiumBy.ACCESSIBILITY_ID, 'Let\'s Get Started')))
    get_started_btn.click()

    # 2. Sign Up
    signup_tab = wait.until(EC.presence_of_element_located((AppiumBy.ACCESSIBILITY_ID, 'Sign Up')))
    signup_tab.click()

    # 3. Enter Signup Creds
    email_field = wait.until(EC.presence_of_element_located((AppiumBy.XPATH, '//android.widget.EditText[2]'))) # Assuming 1st is Name, 2nd is Email, 3rd is Password
    email_field.send_keys("newuser@example.com")
    
    pass_field = driver.find_element(AppiumBy.XPATH, '//android.widget.EditText[3]')
    pass_field.send_keys("password123")
    
    submit_signup_btn = driver.find_element(AppiumBy.ACCESSIBILITY_ID, 'Sign Up')
    submit_signup_btn.click()

    # 4. Success -> Redirected to Login (or Home)
    # The requirement says signup -> login, so usually login follows.
    # Assuming the app stays on Login or we tap Login.
    
    login_btn = wait.until(EC.presence_of_element_located((AppiumBy.ACCESSIBILITY_ID, 'Login')))
    login_btn.click()

    # 5. Enter Login Creds
    login_email = wait.until(EC.presence_of_element_located((AppiumBy.XPATH, '//android.widget.EditText[1]')))
    login_email.send_keys("newuser@example.com")
    
    login_pass = driver.find_element(AppiumBy.XPATH, '//android.widget.EditText[2]')
    login_pass.send_keys("password123")
    
    submit_login_btn = driver.find_element(AppiumBy.ACCESSIBILITY_ID, 'Login')
    submit_login_btn.click()
    
    # 6. Assert Home
    hello_text = wait.until(EC.presence_of_element_located((AppiumBy.ACCESSIBILITY_ID, 'Hello')))
    assert hello_text.is_displayed()
    print("Auth Test (Signup -> Login) Passed!")

except Exception as e:
    print(f"Test Failed: {e}")
    driver.save_screenshot('../docs/results/auth_fail.png')
finally:
    driver.quit()
