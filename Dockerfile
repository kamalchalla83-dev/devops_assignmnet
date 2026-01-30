FROM docker:27-dind

RUN apk add --no-cache bash curl
RUN curl -s https://raw.githubusercontent.com/k3d-io/k3d/main/install.sh | bash
RUN curl -s https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
RUN curl -LO https://storage.googleapis.com/kubernetes-release/release/v1.29.0/bin/linux/amd64/kubectl \
 && chmod +x kubectl && mv kubectl /usr/local/bin/

WORKDIR /app
COPY . .

CMD ["sh", "start.sh"]

