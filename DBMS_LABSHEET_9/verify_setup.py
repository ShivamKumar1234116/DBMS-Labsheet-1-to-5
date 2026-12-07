"""
Q1. Verify Python environment, Flask, PyMongo, and optional MongoDB connection.
"""
import sys
from importlib.metadata import version


def main():
    print(f"Python version: {sys.version}")

    try:
        import flask  # noqa: F401
        print(f"Flask imported successfully (version: {version('flask')})")
    except ImportError as exc:
        print(f"Flask import failed: {exc}")
        sys.exit(1)

    try:
        import pymongo
        print(f"PyMongo imported successfully (version: {pymongo.__version__})")
    except ImportError as exc:
        print(f"PyMongo import failed: {exc}")
        sys.exit(1)

    try:
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=2000)
        client.admin.command("ping")
        print("MongoDB server connection: SUCCESS (mongodb://localhost:27017/)")
    except Exception as exc:
        print(f"MongoDB server ping failed (make sure mongod is running): {exc}")


if __name__ == "__main__":
    main()
