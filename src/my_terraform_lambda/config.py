import os
import json
import abc
import boto3


class SecretManager(abc.ABC):
    """
    Abstract base class for secret management.
    Provides a common interface for retrieving secrets across different environments.
    """

    @abc.abstractmethod
    def get_secret(self):
        """
        Abstract method to retrieve secret.
        Must be implemented by concrete subclasses.

        :return: Dictionary containing secret configuration
        """
        pass


class AWSSecretManager(SecretManager):
    """
    AWS-specific implementation of SecretManager.
    Retrieves secrets from AWS Secrets Manager using environment variables.
    """

    def __init__(self):
        self.secret_arn = os.environ.get("SECRET_ARN")

        if not self.secret_arn:
            raise EnvironmentError("SECRET_ARN environment variable is not set")

        # Create a Secrets Manager client
        session = boto3.Session()
        self.client = session.client("secretsmanager")

    def get_secret(self):
        try:
            # Retrieve the secret
            get_secret_value_response = self.client.get_secret_value(
                SecretId=self.secret_arn
            )

            # Depending on which type of secret, parse accordingly
            if "SecretString" in get_secret_value_response:
                secret = get_secret_value_response["SecretString"]
                return json.loads(secret)
            else:
                # If binary secret, decode
                return json.loads(
                    get_secret_value_response["SecretBinary"].decode("utf-8")
                )
        except Exception as e:
            raise ValueError(f"Error retrieving secret from AWS: {e}")


class LocalSecretManager(SecretManager):
    def get_secret(self):
        return {
            "local_dev_secret": "development_secret_value",
            "mock_credentials": {
                "username": "local_dev_user",
                "password": "local_dev_password",
            },
        }


def get_secret_manager() -> SecretManager:
    # Check if we're in a local development environment
    if os.environ.get("ENV", "local").lower() == "local":
        return LocalSecretManager()

    # Default to AWS SecretManager
    return AWSSecretManager()
