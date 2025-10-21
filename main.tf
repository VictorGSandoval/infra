# Namespace para Argo CD
resource "kubernetes_namespace" "argocd" {
  metadata { name = "argocd" }
}

# Instalar Argo CD con Helm
resource "helm_release" "argo_cd" {
  name       = "argo-cd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  namespace  = kubernetes_namespace.argocd.metadata[0].name
  version    = "6.9.4"

  values = [<<-YAML
    configs:
      params:
        server.insecure: true
    server:
      service:
        type: NodePort
  YAML
  ]
}

# Namespace para las aplicaciones
resource "kubernetes_namespace" "demo" {
  metadata { name = "demo" }
}
