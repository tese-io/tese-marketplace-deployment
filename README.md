# Tese Marketplace Kubernetes Deployment

Production-ready Kubernetes deployment configuration for the Tese Marketplace platform with HTTPS support and Traefik ingress controller.

## 🚀 Quick Start

```bash
cd k8s/
./deploy.sh
```

## 📁 Project Structure

```
├── k8s/                          # Kubernetes configurations
│   ├── deployments/              # Application deployments
│   │   ├── backend-deployment.yaml
│   │   ├── storefront-deployment.yaml
│   │   └── vendor-panel-deployment.yaml
│   ├── ingress/                  # Ingress configurations
│   │   ├── ingress-https.yaml    # HTTPS ingress (production)
│   │   └── ingress-http.yaml     # HTTP ingress (development)
│   ├── deploy.sh                 # Main deployment script
│   ├── services.yaml             # Service definitions
│   ├── namespace.yaml            # Namespace configuration
│   └── README.md                 # Detailed deployment guide
├── scripts/                      # Utility scripts
│   ├── tese-cli.js              # CLI management tool
│   ├── maintenance.sh           # Maintenance utilities
│   └── package.json             # Script dependencies
└── docs/                        # Documentation
    ├── admin/                   # Admin guides
    └── guides/                  # User guides
```

## ✅ Features

- **🔒 HTTPS Support**: Automatic SSL certificates via Cloudflare
- **🚀 Traefik Ingress**: Modern ingress controller with load balancing
- **📦 Microservices**: Separate deployments for backend, storefront, and vendor panel
- **🔄 Auto-deployment**: One-command deployment with health checks
- **📊 Monitoring**: Built-in health checks and status monitoring
- **🛡️ Security**: CORS configuration and security headers

## 🌐 Live URLs

- **Storefront**: https://marketplace.tese.io
- **Backend API**: https://api.marketplace.tese.io
- **Vendor Panel**: https://vendor.marketplace.tese.io

## 📖 Documentation

- [Detailed Deployment Guide](k8s/README.md) - Complete setup instructions
- [Admin Guide](docs/admin/) - Administrative documentation
- [User Guides](docs/guides/) - End-user documentation

## 🔧 Requirements

- Kubernetes cluster (RKE2 recommended)
- kubectl configured
- Traefik ingress controller
- Cloudflare DNS (for SSL)

## 🚀 Deployment Status

✅ **Production Ready** - All services deployed and tested with HTTPS support.

---

For detailed deployment instructions, see [k8s/README.md](k8s/README.md)