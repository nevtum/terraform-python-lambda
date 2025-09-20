import json
from .config import get_secret_manager


def lambda_handler(event, context):
    # Get the appropriate secret manager (AWS or Local)
    secret_manager = get_secret_manager()

    # Retrieve the secret
    secret = secret_manager.get_secret()

    # Return the secret (or perform further processing)
    return {"statusCode": 200, "body": json.dumps(secret)}


if __name__ == "__main__":
    print("Running lambda handler locally")
    event = {}
    context = None
    result = lambda_handler(event, context)
    print(result)
