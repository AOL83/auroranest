# TerenceOS A005 — internal browser runtime

This is a real Firefox ESR process in a Linux container, displayed using noVNC inside Aurora's existing Meta-Computer. It is not a Windows 98 network repair, a full hardware VM, or a host browser shortcut.

## Start on your own computer

Install and start Docker Desktop (Linux containers), clone or download this repository, then from its root run:

    docker compose up --build

Open http://localhost:8766/ and select Meta-Computer > Internal Firefox. Google should open within the streamed Linux desktop. The runtime is not deployed by GitHub Pages. Stop with Ctrl+C or docker compose down. Browser state and downloads remain in the browser-home Docker volume. Do not use docker compose down -v unless you intend to erase them.

## Boundaries

Only loopback port 8766 is published. The raw VNC and WebSocket backend bind to container loopback; nginx rejects non-local Host values and cross-origin WebSocket requests. This is a single-user local development runtime, not an authenticated public service. Do not expose it to the internet. Existing Aurora live controls are unchanged; SCX is not connected to this browser's outbound network. The container has ordinary internet egress, not a sovereign default-deny firewall. Docker/Firefox sandbox compatibility and the actual Google session must be tested on the deployment host. The browser image is not a full virtual machine.
