from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn
from SeleniumLibrary import SeleniumLibrary

class mock_location:
    @keyword
    def override_geolocation(self, latitude=28.6139, longitude=77.2090, accuracy=100):
        sl = BuiltIn().get_library_instance('SeleniumLibrary')
        driver = sl.driver
        params = {
            "latitude": float(latitude),
            "longitude": float(longitude),
            "accuracy": int(accuracy)
        }
        driver.execute_cdp_cmd("Emulation.setGeolocationOverride", params)
