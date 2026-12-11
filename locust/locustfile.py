<<<<<<< HEAD
﻿from locust import HttpUser, task, between

class WebsiteUser(HttpUser):
    wait_time = between(1, 2)

    @task
    def index(self):
        self.client.get("/")
=======
"""Scenarios de charge Locust pour l'application FastAPI."""

from locust import HttpUser, between, task


class FastAPIUser(HttpUser):
    """Utilisateur simule qui utilise plusieurs endpoints de l'application."""

    wait_time = between(1, 3)

    @task(5)
    def health_check(self):
        self.client.get("/health", name="/health")

    @task(3)
    def greeting(self):
        self.client.get("/greeting", params={"name": "Locust"}, name="/greeting")

    @task(3)
    def addition(self):
        self.client.get(
            "/addition",
            params={"a": 12, "b": 8},
            name="/addition",
        )

    @task(2)
    def multiplication(self):
        self.client.post(
            "/multiply",
            json={"a": 6, "b": 7},
            name="/multiply",
        )

    @task(1)
    def division(self):
        self.client.post(
            "/divide",
            json={"a": 42, "b": 6},
            name="/divide",
        )
>>>>>>> origin/feature/locust-load-testing
