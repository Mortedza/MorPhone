import io
import plistlib
import unittest
import zipfile

from check_island_ipa import check_ipa


class IslandPackageTests(unittest.TestCase):
    def setUp(self):
        self.app = dict(CFBundleIdentifier="test.phone", CFBundleExecutable="Tether",
                        NSSupportsLiveActivities=True)
        self.widget = dict(CFBundleIdentifier="test.phone.renamed", CFBundleExecutable="Island",
                           NSExtension=dict(NSExtensionPointIdentifier="com.apple.widgetkit-extension"))

    def package(self, include_widget=True, executable=True):
        output = io.BytesIO()
        root = "Payload/Cellular.app/"
        with zipfile.ZipFile(output, "w") as archive:
            archive.writestr(root + "Info.plist", plistlib.dumps(self.app))
            archive.writestr(root + "Tether", b"app")
            if include_widget:
                root += "PlugIns/TetherIsland.appex/"
                archive.writestr(root + "Info.plist", plistlib.dumps(self.widget, fmt=plistlib.FMT_BINARY))
                if executable:
                    archive.writestr(root + "Island", b"widget")
        return output

    def test_resigned_ids_and_mixed_plist_formats(self):
        self.assertEqual(check_ipa(self.package()), ("test.phone", "test.phone.renamed"))

    def test_stripped_extension(self):
        with self.assertRaisesRegex(ValueError, "TetherIsland.appex/Info.plist"):
            check_ipa(self.package(include_widget=False))

    def test_missing_executable(self):
        with self.assertRaisesRegex(ValueError, "TetherIsland.appex/Island"):
            check_ipa(self.package(executable=False))

    def test_string_instead_of_boolean(self):
        self.app["NSSupportsLiveActivities"] = "true"
        with self.assertRaisesRegex(ValueError, "NSSupportsLiveActivities"):
            check_ipa(self.package())

    def test_wrong_extension_type(self):
        self.widget["NSExtension"] = {}
        with self.assertRaisesRegex(ValueError, "WidgetKit"):
            check_ipa(self.package())

    def test_mismatched_ids(self):
        self.widget["CFBundleIdentifier"] = "test.phone2.island"
        with self.assertRaisesRegex(ValueError, "bundle ID"):
            check_ipa(self.package())


if __name__ == "__main__":
    unittest.main()
