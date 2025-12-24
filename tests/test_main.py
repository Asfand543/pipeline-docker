from app.main import app

def test_home():
    client = app.test_client()
    response = client.get('/')
    assert response.data == b"Hello from Jenkins Docker CI/CD!"
    assert response.status_code == 200
