from setuptools import setup, find_packages

setup(
    name="episode_backend",
    version="0.1.0",
    packages=find_packages(),
    install_requires=[
        "fastapi==0.116.1",
        "uvicorn==0.35.0",
        "numpy==1.26.4",
        "faiss-cpu==1.7.4",
        "langchain==0.3.27",
        "langchain-community==0.3.27",
        "google-genai==1.30.0",
        "langchain-google-genai",
        "tiktoken==0.5.2",
        "PyJWT==2.10.1",
        "mangum==0.19.0",
        "errorhub==0.3.1",
    ],
    extras_require={
        "dev": [
            "boto3==1.42.4",
        ],
    },
    entry_points={
        "console_scripts": [],
    },
)
