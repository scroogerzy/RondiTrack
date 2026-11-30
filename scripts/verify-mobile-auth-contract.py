#!/usr/bin/env python3
import json
import os
import urllib.error
import urllib.request
import uuid

BASE = os.environ.get('API_BASE_URL', 'http://127.0.0.1:5076').rstrip('/')
EMAIL = f"mobile-ci-{uuid.uuid4().hex}@example.test"
PASSWORD = f"{uuid.uuid4().hex}Aa!"


def request(method, path, *, body=None, headers=None):
    request_headers = {'Accept': 'application/json'}
    if headers:
        request_headers.update(headers)
    data = None
    if body is not None:
        data = json.dumps(body).encode('utf-8')
        request_headers['Content-Type'] = 'application/json'
    elif method.upper() == 'POST':
        data = b''
    req = urllib.request.Request(
        BASE + path,
        data=data,
        headers=request_headers,
        method=method.upper(),
    )
    try:
        with urllib.request.urlopen(req, timeout=10) as response:
            return response.status, response.headers, response.read()
    except urllib.error.HTTPError as error:
        return error.code, error.headers, error.read()


def json_body(raw):
    return json.loads(raw.decode('utf-8')) if raw else {}


def refresh_cookie(headers):
    for value in headers.get_all('Set-Cookie', []):
        pair = value.split(';', 1)[0].strip()
        if pair.startswith('refresh_token='):
            return pair
    raise RuntimeError('The response omitted the refresh_token cookie.')


print('1/5 Register a unique mobile contract-test account')
status, headers, body = request(
    'POST',
    '/api/v1/auth/register',
    body={
        'fullName': 'RondiTrack Mobile Contract Test',
        'email': EMAIL,
        'password': PASSWORD,
    },
)
assert status == 201, f'registration returned HTTP {status}'
assert json_body(body).get('email') == EMAIL, 'registration response email mismatch'
assert not headers.get_all('Set-Cookie'), 'registration must not sign the user in'

print('2/5 Login and capture the refresh cookie')
status, headers, body = request(
    'POST', '/api/v1/auth/login', body={'email': EMAIL, 'password': PASSWORD}
)
assert status == 200, f'login returned HTTP {status}'
tokens = json_body(body)
assert tokens.get('accessToken'), 'login omitted accessToken'
cookie = refresh_cookie(headers)

print('3/5 Call the authenticated home endpoint')
status, _, _ = request(
    'GET',
    '/api/v1/me/home',
    headers={'Authorization': f"Bearer {tokens['accessToken']}"},
)
assert status == 200, f'authenticated home returned HTTP {status}'

print('4/5 Rotate refresh credentials and use the new access token')
status, headers, body = request(
    'POST', '/api/v1/auth/refresh', headers={'Cookie': cookie}
)
assert status == 200, f'refresh returned HTTP {status}'
rotated = json_body(body)
assert rotated.get('accessToken'), 'refresh omitted accessToken'
rotated_cookie = refresh_cookie(headers)
assert rotated_cookie != cookie, 'refresh cookie did not rotate'
status, _, _ = request(
    'GET',
    '/api/v1/me/home',
    headers={'Authorization': f"Bearer {rotated['accessToken']}"},
)
assert status == 200, f'home with refreshed token returned HTTP {status}'

print('5/5 Logout and ensure the rotated refresh cookie is revoked')
status, _, _ = request(
    'POST', '/api/v1/auth/logout', headers={'Cookie': rotated_cookie}
)
assert status == 204, f'logout returned HTTP {status}'
status, _, _ = request(
    'POST', '/api/v1/auth/refresh', headers={'Cookie': rotated_cookie}
)
assert status == 401, f'revoked refresh cookie returned HTTP {status}, expected 401'

print('LIVE MOBILE AUTH CONTRACT PASSED.')
