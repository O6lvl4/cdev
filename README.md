# cdev - Claude Development CLI Tool

🚀 **Autonomous project builder using Claude Code with bypass permissions**

`cdev` is a powerful command-line tool that leverages Claude Code's trusted execution mode to build complete projects autonomously. Simply describe what you want to build, and `cdev` will create the entire project structure, install dependencies, and set up everything you need.

## ✨ Features

- 🤖 **Autonomous Project Building** - Describe your project, get a complete implementation
- 🔓 **Trusted Execution** - Uses Claude Code's bypass permissions for full automation  
- 📦 **Multi-Framework Support** - Next.js, React, Express, Python, and more
- ⚡ **Zero Configuration** - Works out of the box after installation
- 🛡️ **Built-in Safety** - Dependency checking and validation
- 📊 **Project Analytics** - Shows project structure and next steps

## 🚀 Quick Start

### Installation

```bash
# Method 1: One-line install (recommended)
curl -sSL https://raw.githubusercontent.com/yourusername/cdev/main/install.sh | bash

# Method 2: Manual install
git clone https://github.com/yourusername/cdev.git
cd cdev
./cdev install
```

### Basic Usage

```bash
# Web applications
cdev build "Next.js app with TypeScript and Tailwind" ./my-app
cdev build "Go REST API with PostgreSQL and JWT auth" ./api-server

# Mobile applications  
cdev build "Flutter cross-platform mobile app with Firebase" ./mobile-app
cdev build "React Native app with navigation and state management" ./rn-app

# Desktop applications
cdev build "Electron desktop app with auto-updater" ./desktop-app
cdev build "Rust desktop app with Tauri and modern UI" ./tauri-app

# System tools
cdev build "CLI tool in Go with subcommands and config" ./cli-tool
cdev build "Python data processing script with pandas" ./data-processor
```

## 📖 Commands

### Core Commands

```bash
cdev build "<description>" <directory>    # Build a complete project
cdev install                             # Install cdev globally
cdev doctor                              # Check installation and dependencies
cdev version                             # Show version information
cdev help                                # Show help
```

### Examples

```bash
# Web Applications
cdev build "Django e-commerce with PostgreSQL and Redis" ./shop-app
cdev build "Rust web service with Actix and SQLite" ./blog-api
cdev build "Phoenix real-time chat with LiveView" ./chat-app

# Mobile & Desktop
cdev build "SwiftUI iOS app with Core Data" ./ios-app
cdev build "Kotlin multiplatform mobile app" ./kmp-app
cdev build "Qt desktop application with C++" ./desktop-tool

# System & DevOps
cdev build "Terraform infrastructure as code" ./infra
cdev build "Docker containerized microservice" ./service
cdev build "GitHub action with custom Docker image" ./gh-action

# Games & Graphics
cdev build "Unity 3D game with multiplayer" ./game
cdev build "Godot 2D platformer with physics" ./platformer
cdev build "OpenGL graphics demo in C++" ./graphics
```

## 🏗️ Project Types (No Limitations!)

**cdev can build ANY type of project** - just describe what you want! Here are some popular examples:

| Category | Languages & Frameworks | Examples |
|----------|------------------------|----------|
| **Frontend** | React, Vue, Angular, Svelte, Next.js | SPAs, dashboards, landing pages |
| **Backend** | Node.js, Python, Go, Rust, Java, C# | APIs, microservices, web servers |
| **Mobile** | React Native, Flutter, Kotlin, Swift | iOS/Android apps, cross-platform |
| **Desktop** | Electron, Tauri, GTK, Qt, .NET | Cross-platform desktop applications |
| **Games** | Unity, Godot, Pygame, Rust/Bevy | 2D/3D games, game engines |
| **ML/AI** | Python, TensorFlow, PyTorch, R | Machine learning, data science |
| **DevOps** | Docker, Kubernetes, Terraform | Infrastructure, automation |
| **Blockchain** | Solidity, Web3, Rust, Go | Smart contracts, DApps |

**Not limited to these** - cdev adapts to any technology stack based on your description!

## ⚙️ Requirements

- **Claude Code** (https://claude.ai/code) - Required for AI-powered building
- **Bash 4.0+** - Shell environment 
- **Internet Connection** - For downloading dependencies
- **Node.js** (optional) - For JavaScript/TypeScript projects
- **Python** (optional) - For Python projects

## 📁 Project Structure

After installation, `cdev` creates the following structure:

```
~/.cdev/
├── bin/cdev              # Main executable
├── config/
│   └── settings.conf     # Configuration file
├── logs/                 # Execution logs
├── VERSION              # Installed version
└── INSTALLED            # Installation timestamp
```

## 🔧 Configuration

Edit `~/.cdev/config/settings.conf`:

```bash
# cdev configuration
CDEV_DEFAULT_TIMEOUT=300000     # 5 minutes default timeout
CDEV_LOG_LEVEL=info             # Logging level
CDEV_AUTO_INSTALL_DEPS=true     # Auto-install project dependencies
```

## 🛠️ Advanced Usage

### Custom Timeouts

```bash
# For large projects that need more time
cdev build "Complex enterprise application" ./big-app 600000  # 10 minutes
```

### Environment Variables

```bash
export CDEV_LOG_LEVEL=debug     # Enable debug logging
export CDEV_HOME=/custom/path   # Custom installation directory
```

### Integration with CI/CD

```bash
# In your CI pipeline
cdev doctor                     # Verify installation
cdev build "$PROJECT_SPEC" ./build-output
```

## 🔍 Troubleshooting

### Common Issues

**`claude` command not found:**
```bash
# Install Claude Code first
# Visit: https://claude.ai/code
cdev doctor  # Check installation status
```

**Permission denied:**
```bash
chmod +x ~/.cdev/bin/cdev
source ~/.bashrc  # or restart terminal
```

**Project not building correctly:**
```bash
# Check logs for errors
ls ~/.cdev/logs/

# Try with more specific description
cdev build "Next.js 15 app with App Router and TypeScript" ./my-app
```

### Health Check

```bash
cdev doctor
```

Output should show:
- ✅ Binary: Found
- ✅ PATH: Configured  
- ✅ Claude Code: Available
- ✅ jq: Available (optional)

## 🤝 Contributing

We welcome contributions! Here's how to get started:

1. **Fork the repository**
2. **Create a feature branch**: `git checkout -b feature/amazing-feature`
3. **Make your changes**: Follow the existing code style
4. **Test thoroughly**: `./cdev doctor && ./cdev build "test app" /tmp/test`
5. **Submit a pull request**: Describe your changes clearly

### Development Setup

```bash
git clone https://github.com/yourusername/cdev.git
cd cdev
./cdev doctor  # Check dependencies
./cdev build "test project" /tmp/test-build  # Test functionality
```

## 📝 License

MIT License - see [LICENSE](LICENSE) file for details.

## 🌟 Examples Gallery

### Next.js E-commerce

```bash
cdev build "Next.js 15 e-commerce with Stripe, auth, and admin dashboard" ./store
```

**Creates:**
- Complete Next.js application with App Router
- Stripe payment integration
- User authentication system  
- Admin dashboard for product management
- TypeScript and Tailwind CSS setup

### Express.js API

```bash
cdev build "Express API with JWT auth, MongoDB, rate limiting, and Swagger docs" ./api
```

**Creates:**
- RESTful API with Express.js
- JWT-based authentication
- MongoDB integration with Mongoose
- API rate limiting middleware
- Swagger documentation setup
- Environment configuration

### React Dashboard

```bash
cdev build "React admin dashboard with charts, tables, dark mode, and responsive design" ./dashboard
```

**Creates:**
- Modern React application with hooks
- Interactive charts and data visualization
- Data tables with sorting/filtering
- Dark/light mode toggle
- Fully responsive design
- Component library setup

## 🎯 Roadmap

- [ ] **Plugin System** - Extensible architecture for custom builders
- [ ] **Templates** - Pre-built project templates for common use cases  
- [ ] **Multi-language** - Support for more programming languages
- [ ] **Cloud Deployment** - Automatic deployment to popular platforms
- [ ] **Team Collaboration** - Shared project configurations
- [ ] **Performance Metrics** - Build time and success rate tracking

## 💡 Tips & Best Practices

### Writing Effective Descriptions

**Good:**
```bash
cdev build "Next.js 15 blog with MDX, syntax highlighting, and SEO optimization" ./blog
```

**Better:**
```bash  
cdev build "Next.js 15 blog using App Router, MDX for content, Prism.js syntax highlighting, next-seo for SEO, Tailwind for styling, and dark mode support" ./blog
```

### Project Organization

- Use descriptive directory names
- Specify framework versions when needed
- Include key features in descriptions
- Mention styling preferences (Tailwind, styled-components, etc.)

### Performance Optimization

- Use SSD storage for faster builds
- Close unnecessary applications during builds
- Consider using `timeout` parameter for large projects

---

**Built with ❤️ using Claude Code**

*Transform ideas into code with the power of AI! 🚀*