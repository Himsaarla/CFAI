# 🤖 Warehouse Robot Task Scheduler
### Real-Time AI Dispatch & Telemetry System
 
> A full-stack Digital Twin platform for autonomous warehouse robot fleet management — featuring real-time telemetry, AI-powered task dispatching, and dynamic deadlock resolution.
 
---
 
## 📋 Table of Contents
 
- [Overview](#overview)
- [System Architecture](#system-architecture)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Running the Application](#running-the-application)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Team](#team)
---
 
## Overview
 
The Warehouse Robot Task Scheduler is an enterprise-grade Digital Twin system that simulates and manages a fleet of autonomous warehouse robots. It provides:
 
- **Sub-second telemetry** for live robot tracking across a Cartesian warehouse grid
- **Autonomous task dispatch** that matches payloads (Light / Heavy / Bulk) to the correct robot type without human intervention
- **AI-driven collision avoidance** using custom pathfinding and deadlock-resolution maneuvers ("Sidestep" and "Narrow Aisle Squeeze")
- **Live congestion heatmaps** and fleet health dashboards via a React command center
---
 
## System Architecture
 
```
┌─────────────────────────────────────────────────────────┐
│                      CLIENT LAYER                       │
│         React Dashboard  ─  Vercel / localhost:5173     │
└───────────────────────┬─────────────────────────────────┘
                        │  WebSocket (Socket.io)
┌───────────────────────▼─────────────────────────────────┐
│                   MIDDLEWARE LAYER                      │
│        Socket.io Bridge  ─  Node.js server.js           │
└───────────────────────┬─────────────────────────────────┘
                        │  HTTP / REST
┌───────────────────────▼─────────────────────────────────┐
│                     SERVER LAYER                        │
│      FastAPI (Python) AI Engine  ─  localhost:8000      │
└─────────────────────────────────────────────────────────┘
```
 
---
 
## Project Structure
 
```
warehouse-digital-twin/
├── frontend-dashboard/        # React + Vite UI
│   ├── src/
│   └── package.json
├── websocket-server/          # Node.js Socket.io dispatcher
│   └── server.js
├── backend-engine/            # Python FastAPI AI engine
│   ├── main.py
│   └── venv/
├── package.json               # Root-level socket.io-client dep
├── package-lock.json
└── start_all.bat              # One-click launcher (Windows)
```
 
---
 
## Prerequisites
 
Make sure the following are installed on your system:
 
| Tool | Version | Purpose |
|------|---------|---------|
| [Node.js](https://nodejs.org/) | ≥ 10.0.0 | WebSocket server & React frontend |
| [Python](https://www.python.org/) | ≥ 3.8 | FastAPI AI backend engine |
| [npm](https://www.npmjs.com/) | ≥ 6.x | Package management |
| [uvicorn](https://www.uvicorn.org/) | latest | ASGI server for FastAPI |
 
---
 
## Installation
 
### 1. Clone the repository
 
```bash
git clone https://github.com/sudharshini-dev/warehouse-robot-task-scheduler.git
cd warehouse-robot-task-scheduler
```
 
### 2. Install root dependencies
 
```bash
npm install
```
 
### 3. Install frontend dependencies
 
```bash
cd frontend-dashboard
npm install
cd ..
```
 
### 4. Install Node.js server dependencies
 
```bash
cd websocket-server
npm install
cd ..
```
 
### 5. Set up the Python virtual environment
 
```bash
cd backend-engine
python -m venv venv
 
# Windows
venv\Scripts\activate
 
# macOS / Linux
source venv/bin/activate
 
pip install fastapi uvicorn
cd ..
```
 
---
 
## Running the Application
 
### Option A — One-Click Launch (Windows)
 
Simply double-click `start_all.bat` or run it from a terminal:
 
```bat
start_all.bat
```
 
This will:
1. Start the **Node.js Master Dispatcher** (`websocket-server/server.js`)
2. Start the **Python AI Engine** (`backend-engine/main.py` via uvicorn)
3. Start the **React Dashboard** (`frontend-dashboard` via Vite)
4. Open your browser at `http://localhost:5173` after 5 seconds
### Option B — Manual Launch (macOS / Linux / Windows)
 
Open three separate terminals:
 
**Terminal 1 — WebSocket Server**
```bash
cd websocket-server
node server.js
```
 
**Terminal 2 — Python AI Engine**
```bash
cd backend-engine
# Windows
venv\Scripts\activate
# macOS/Linux
source venv/bin/activate
 
uvicorn main:app --reload
```
 
**Terminal 3 — React Dashboard**
```bash
cd frontend-dashboard
npm run dev
```
 
Then open [http://localhost:5173](http://localhost:5173) in your browser.
 
### Service Ports
 
| Service | URL |
|---------|-----|
| React Dashboard | http://localhost:5173 |
| Python AI Engine | http://localhost:8000 |
| WebSocket Server | ws://localhost (default Socket.io port) |
 
---
 
## Features
 
### 🖥️ Real-Time Digital Twin Dashboard
Live Cartesian-grid visualization of the warehouse floor with precise robot coordinates, active payload states, and congestion heatmaps. Updates with sub-second latency.
 
### ⚙️ Autonomous Dispatch Engine
Simulates live ERP data streams and instantly assigns incoming tasks to the optimal robot unit (Light, Heavy, or Bulk) — no human micromanagement required.
 
### 🧠 Dynamic Traffic Management AI
Custom pathfinding algorithms that actively predict collisions and reroute robots in real time.
 
### 🔀 Deadlock Resolution Protocols
Two built-in AI escape maneuvers to keep traffic flowing:
- **Sidestep Maneuver** — temporarily offsets a robot to let another pass
- **Narrow Aisle Squeeze** — coordinates simultaneous passage through tight corridors
### ⚡ Sub-50ms Telemetry Sync
Persistent WebSocket connections via Socket.io ensure battery health, task queues, and system logs update instantly on the dashboard.
 
---
 
## Tech Stack
 
| Layer | Technologies |
|-------|-------------|
| **Frontend** | React.js, Vite, TypeScript, Tailwind CSS |
| **WebSocket Server** | Node.js, Socket.io |
| **AI Backend** | Python, FastAPI, uvicorn |
| **Real-Time Comm** | Socket.io (WebSockets) |
| **Cloud / Hosting** | Vercel (frontend), Render (backend) |
| **Dev Tools** | GitHub, VS Code |
 
---
 
## Team
 
**Course:** DSA-II Project — FED Department, Semester I–III (2025–26)
**Institution:** KLH (Koneru Lakshmaiah Education Foundation)
 
| Name | Roll Number |
|------|-------------|
| DASARI TEJAS | 2520030407 |
| AARLA HIMESH | 2520030317 |
 
---
 
## 🔗 Links
 
- **GitHub:** https://github.com/sudharshini-dev/warehouse-robot-task-scheduler
- **Live Demo:** https://vercel.com/sudharshini-devs-projects/warehouse-robot-task-scheduler
