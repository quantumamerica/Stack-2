from django.test import SimpleTestCase


class SmokeTest(SimpleTestCase):
    def test_home_responde(self):
        response = self.client.get('/')
        self.assertEqual(response.status_code, 200)
