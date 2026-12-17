# Lab 1 – Multi-Container Networking & Reverse Proxy

## Question 1
Why is a user-defined bridge network preferred over the default
bridge network for multi-service applications?

## Answer

A user-defined bridge network provides automatic DNS resolution,
allowing containers to communicate using service names instead
of hardcoded IP addresses.

It also provides better network isolation, flexible configuration
and easier container management.

In our implementation, all four containers are connected to
the app-net bridge network. The frontend communicates with the
backend using backend:3000, while the backend communicates with
PostgreSQL and Redis using their respective service names.

## Question 2
Explain how Nginx acts as a reverse proxy in your setup and
state the purpose of forwarding original client headers to
the backend.

## Answer

Nginx acts as a single entry point for incoming client requests.
It serves the React frontend and forwards requests matching
/api/ and /health to the Express backend at backend:3000.

Only Nginx is published on localhost port 8080, while the backend,
PostgreSQL and Redis remain within the Docker network.

The following headers preserve original request information:

- Host: Preserves the requested hostname.
- X-Real-IP: Provides the connecting client's IP address.
- X-Forwarded-For: Maintains the chain of client and proxy IPs.
- X-Forwarded-Proto: Identifies the original HTTP or HTTPS protocol.

These headers support accurate logging, request tracking,
debugging and protocol-aware application behaviour.