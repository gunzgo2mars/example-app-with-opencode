# Todo App - Ruby on Rails

A simple CRUD todo list application built with Ruby on Rails, featuring day/week/month views and Bootstrap CSS styling.

## Tech Stack

| Layer | Technology |
|-------|------------|
| **Framework** | Ruby on Rails 8.0 |
| **Database** | PostgreSQL 16 |
| **Frontend** | Bootstrap 5.3, Sass |
| **JavaScript** | Turbo, Stimulus |
| **CSS Build** | CSS Bundling (Sass) |
| **Container** | Docker Compose |

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        Client (Browser)                     │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐│
│  │   Turbo     │  │  Stimulus   │  │  Bootstrap 5 CSS     ││
│  │  (SPA-like) │  │   (JS)       │  │  (Responsive UI)    ││
│  └──────┬──────┘  └──────┬──────┘  └─────────────────────┘│
└─────────┼────────────────┼──────────────────────────────────┘
          │                │
          ▼                ▼
┌─────────────────────────────────────────────────────────────┐
│                    Rails Application                          │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │                   TodosController                        │ │
│  │  - index (with day/week/month filtering)               │ │
│  │  - new, create                                          │ │
│  │  - edit, update                                         │ │
│  │  - destroy                                              │ │
│  └─────────────────────────────────────────────────────────┘ │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐  │
│  │  Todo Model  │  │   Routes      │  │   Views (ERB)    │  │
│  │  - title     │  │  /todos       │  │  - index         │  │
│  │  - desc      │  │  /day,week    │  │  - new, edit     │  │
│  │  - due_date  │  │  /month       │  │                  │  │
│  │  - status    │  │               │  │                  │  │
│  └──────────────┘  └──────────────┘  └─────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
          │
          ▼
┌─────────────────────────────────────────────────────────────┐
│                    PostgreSQL Database                       │
│                        (Docker Container)                    │
└─────────────────────────────────────────────────────────────┘
```

## Database Schema

```
todos
├── id          (bigint, primary key)
├── title       (string, not null)
├── description (text)
├── due_date    (date, not null)
├── status      (boolean, default: false)
├── created_at  (timestamp)
└── updated_at  (timestamp)

Indexes:
└── index_todos_on_status
```

## What is Service Worker?

This project includes service worker support through Hotwire's Turbo. 

**Service Worker** is a JavaScript file that runs in the background of a web browser, acting as a network proxy between the web application and the network. It enables:

- **Offline Support**: Cache application assets and data for offline access
- **Push Notifications**: Receive and display push notifications
- **Background Sync**: Sync data in the background when connection is restored
- **Performance**: Cache frequently accessed resources for faster loading

In this todo app, the service worker is configured via:
- `app/views/pwa/manifest.json.erb` - PWA manifest for installable app
- `app/views/pwa/service-worker.js` - Service worker logic

## Prerequisites

- Ruby 3.4+
- Docker & Docker Compose
- Node.js & Yarn

## How to Run

### Quick Start

```bash
# 1. Start PostgreSQL container
make db-start
# or: docker-compose up -d

# 2. Install dependencies
make install
# or: bundle install && yarn install

# 3. Setup database
make setup
# or: rails db:create db:migrate

# 4. Start development server
make server
# or: ./bin/dev
```

Then open http://localhost:3000

### Using Make Commands

| Command | Description |
|---------|-------------|
| `make help` | Show available commands |
| `make install` | Install bundle and yarn dependencies |
| `make setup` | Full setup (create db, migrate) |
| `make db-start` | Start PostgreSQL container |
| `make db-stop` | Stop PostgreSQL container |
| `make db-reset` | Reset database |
| `make server` | Start dev server with hot reload |
| `make up` | Start all Docker containers |
| `make down` | Stop all Docker containers |

### Manual Commands

```bash
# Start PostgreSQL
docker-compose up -d

# Install dependencies
bundle install
yarn install

# Setup database
rails db:create
rails db:migrate

# Run server
./bin/dev
```

## Project Structure

```
app/
├── assets/
│   ├── builds/          # Compiled CSS
│   └── stylesheets/    # SCSS source files
├── controllers/        # Rails controllers
├── helpers/            # View helpers
├── javascript/
│   ├── application.js # JS entry point
│   └── controllers/   # Stimulus controllers
├── models/            # ActiveRecord models
└── views/
    ├── layouts/       # Application layout
    ├── pwa/           # PWA files (manifest, service worker)
    └── todos/         # Todo views

config/
├── database.yml       # Database configuration
├── routes.rb          # URL routes
└── ...

db/
├── migrate/          # Database migrations
└── schema.rb        # DB schema

docker-compose.yml    # PostgreSQL container config
Makefile             # Development commands
Procfile.dev         # Foreman config (web + css)
```

## Features

- **CRUD Operations**: Create, Read, Update, Delete todos
- **Day/Week/Month Views**: Filter todos by time period
- **Complete/Uncomplete**: Toggle todo completion status
- **Responsive UI**: Bootstrap 5 with mobile support
- **Hot Reload**: Turbo Drive for SPA-like navigation

## Environment Variables

Create `.env` file if needed:

```env
DATABASE_HOST=localhost
DATABASE_PASSWORD=postgres
PORT=3000
```
