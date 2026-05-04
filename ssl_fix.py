# SSLPatch.py
import requests
from requests import Session

# Monkey-patch Session to always use verify=False
original_request = Session.request

def patched_request(self, method, url, **kwargs):
    kwargs['verify'] = False
    return original_request(self, method, url, **kwargs)

Session.request = patched_request