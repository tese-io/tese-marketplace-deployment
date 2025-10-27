# Tese Marketplace Kubernetes Deployment with HTTPS

This directory contains Kubernetes manifests for deploying the Tese Marketplace with automatic HTTPS certificate management.

## 🚀 Quick Start

1. **Deploy to Kubernetes:**
   ```bash
   ./deploy.sh
   ```

2. **Configure your domain in the ingress:**
   - Edit `https-ingress.yaml`
   - Replace `your-domain.com` with your actual domain
   - Update the email address in the ClusterIssuer configuration

3. **Point your DNS to the ingress controller:**
   ```bash
   # Get the external IP of your ingress controller
   kubectl get svc -n ingress-nginx
   ```

## 📁 File Structure

- `namespace.yaml` - Creates the tese-marketplace namespace
- `services.yaml` - ClusterIP services for internal communication
- `backend-deployment.yaml` - Backend API deployment
- `storefront-deployment.yaml` - Storefront deployment  
- `vendor-panel-deployment.yaml` - Vendor panel deployment
- `https-ingress.yaml` - HTTPS ingress with automatic SSL certificates
- `deploy.sh` - Deployment script with cert-manager installation

## 🔒 HTTPS Configuration

The ingress uses cert-manager with Let's Encrypt to automatically provision and renew SSL certificates.

### Prerequisites

- NGINX Ingress Controller
- cert-manager (automatically installed by deploy script)
- DNS records pointing to your ingress controller

### Domain Configuration

Edit `https-ingress.yaml` and update these sections:

```yaml
spec:
  tls:
    - hosts:
        - your-domain.com        # Replace with your domain
        - api.your-domain.com    # Replace with your API subdomain
        - vendor.your-domain.com # Replace with your vendor subdomain
      secretName: your-domain-tls

  rules:
    - host: your-domain.com      # Replace with your domain
    - host: api.your-domain.com  # Replace with your API subdomain
    - host: vendor.your-domain.com # Replace with your vendor subdomain
```

### Email Configuration

Update the email address for Let's Encrypt notifications:

```yaml
spec:
  acme:
    email: admin@your-domain.com  # Replace with your email
```

## 🌐 DNS Setup

Point these subdomains to your ingress controller's external IP:

| Subdomain | Purpose | Target |
|-----------|---------|--------|
| `your-domain.com` | Main storefront | Ingress IP |
| `api.your-domain.com` | Backend API | Ingress IP |
| `vendor.your-domain.com` | Vendor panel | Ingress IP |

### Example DNS Records (A Records)

```
your-domain.com.        300 IN A 1.2.3.4
api.your-domain.com.    300 IN A 1.2.3.4
vendor.your-domain.com. 300 IN A 1.2.3.4
```

## 📊 Monitoring

Check deployment status:

```bash
# Check pods
kubectl get pods -n tese-marketplace

# Check services
kubectl get svc -n tese-marketplace

# Check ingress
kubectl get ingress -n tese-marketplace

# Check SSL certificates
kubectl get certificates -n tese-marketplace

# Check certificate details
kubectl describe certificate your-domain-tls -n tese-marketplace
```

## 🔧 Troubleshooting

### Certificate Issues

```bash
# Check certificate requests
kubectl get certificaterequests -n tese-marketplace

# Check cert-manager logs
kubectl logs -n cert-manager -l app=cert-manager

# Check ingress controller logs
kubectl logs -n ingress-nginx -l app.kubernetes.io/name=ingress-nginx
```

### Common Issues

1. **Certificate pending**: Check DNS propagation and ingress controller accessibility
2. **502 Bad Gateway**: Check if pods are running and services are correctly configured
3. **404 Not Found**: Verify ingress paths and service names match

## 🔄 Updating

To update the deployment:

1. Modify the relevant YAML files
2. Run `./deploy.sh` again
3. Check status with monitoring commands

## 🗑️ Cleanup

To remove the entire deployment:

```bash
kubectl delete namespace tese-marketplace
```

## ⚙️ Advanced Configuration

### Custom Ingress Annotations

The ingress includes these security and performance features:

- Automatic SSL redirect
- Rate limiting (100 requests/minute)
- CORS support
- Security headers (X-Frame-Options, X-Content-Type-Options, etc.)

### Staging Environment

For testing, you can use the staging Let's Encrypt issuer:

```yaml
cert-manager.io/cluster-issuer: "letsencrypt-staging"
```

This avoids rate limits while testing your configuration.
