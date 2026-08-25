resource "kubernetes_namespace_v1" "kubernetes_efs_csi_driver" {
  depends_on = [var.mod_dependency]
  count      = (var.enabled && var.create_namespace && var.namespace != "kube-system") ? 1 : 0

  metadata {
    name = var.namespace
  }
}

# Without this, upgrading to the resource type above would plan to destroy
# the existing namespace (and everything running in it) and recreate it,
# since Terraform otherwise treats the type change as a brand new resource.
moved {
  from = kubernetes_namespace.kubernetes_efs_csi_driver
  to   = kubernetes_namespace_v1.kubernetes_efs_csi_driver
}