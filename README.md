# HubSpot Tools Docker Container

This Docker container provides HubSpot API tools for managing contacts and testing API access.

## Setup

1. Build and start the container:
```bash
cd hubspot
docker compose up -d --build
```

## Usage

### Test API Connection
```bash
docker exec -it hubspot-tools /app/scripts/test_api.sh
```

### Add a Contact
```bash
# With default values (Max Mustermann, 71123)
docker exec -it hubspot-tools /app/scripts/add_contact.sh

# With custom values
docker exec -it hubspot-tools /app/scripts/add_contact.sh "John" "Doe" "123456789"
```

### Interactive Shell
```bash
docker exec -it hubspot-tools /bin/bash
```

## Environment Variables

The container uses environment variables for credentials:
- `HUBSPOT_ACCESS_TOKEN` - Your HubSpot Personal Access Token
- `HUBSPOT_CLIENT_SECRET` - Your HubSpot Client Secret

These are set in `docker-compose.yml`.

## Scripts

- `test_api.sh` - Tests HubSpot API connection and retrieves account info/contacts
- `add_contact.sh` - Adds a new contact to HubSpot

