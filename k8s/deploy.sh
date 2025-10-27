#!/bin/bash

echo "🚀 Deploying Tese Marketplace to Kubernetes..."

# Check if cert-manager is installed
if ! kubectl get crd certificates.cert-manager.io &> /dev/null; then
    echo "⚠️  cert-manager not found. Installing cert-manager..."
    kubectl apply -f https://github.com/cert-manager/cert-manager/releases/download/v1.13.0/cert-manager.yaml
    echo "⏳ Waiting for cert-manager to be ready..."
    kubectl wait --for=condition=ready pod -l app=cert-manager -n cert-manager --timeout=300s
    kubectl wait --for=condition=ready pod -l app=cainjector -n cert-manager --timeout=300s
    kubectl wait --for=condition=ready pod -l app=webhook -n cert-manager --timeout=300s
fi

# Apply namespace
kubectl apply -f namespace.yaml

# Apply services first
kubectl apply -f services.yaml

# Apply deployments
kubectl apply -f deployments/backend-deployment.yaml
kubectl apply -f deployments/storefront-deployment.yaml  
kubectl apply -f deployments/vendor-panel-deployment.yaml

# Wait for deployments to be ready
echo "⏳ Waiting for deployments to be ready..."
kubectl wait --for=condition=available deployment/marketplace-backend -n tese-marketplace --timeout=300s
kubectl wait --for=condition=available deployment/tese-storefront -n tese-marketplace --timeout=300s
kubectl wait --for=condition=available deployment/tese-vendor-panel -n tese-marketplace --timeout=300s

# Apply HTTPS ingress
kubectl apply -f ingress/ingress-https.yaml

echo "✅ Deployment complete!"
echo ""
echo "🔒 HTTPS Access URLs (replace with your domain):"
echo "🔗 Storefront: https://your-domain.com"
echo "🔗 API: https://api.your-domain.com"
echo "🔗 Vendor Panel: https://vendor.your-domain.com"
echo ""
echo "🌐 Default domains (if using tese.io):"
echo "🔗 Storefront: https://marketplace.tese.io"
echo "🔗 API: https://api.marketplace.tese.io"
echo "🔗 Vendor Panel: https://vendor.marketplace.tese.io"
echo ""
echo "📋 Next steps:"
echo "1. Update DNS records to point your domain to the ingress controller"
echo "2. Replace 'your-domain.com' in https-ingress.yaml with your actual domain"
echo "3. Update the email in the ClusterIssuer configuration"
echo ""
echo "📊 Check deployment status:"
echo "kubectl get pods -n tese-marketplace"
echo "kubectl get svc -n tese-marketplace"
echo "kubectl get ingress -n tese-marketplace"
echo "kubectl get certificates -n tese-marketplace"
