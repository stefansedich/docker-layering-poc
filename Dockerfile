FROM build-base AS build

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    libpq-dev=17.6-0+deb13u1 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN pip install botocore

FROM package-base AS package

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    libpq5=17.6-0+deb13u1 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN pip install boto3
