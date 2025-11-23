resource "kubernetes_storage_class" "gp3" {
  metadata { name = "gp3" }
  provisioner = "ebs.csi.aws.com"
  reclaim_policy = "Retain"
  volume_binding_mode = "WaitForFirstConsumer"
  parameters = { type = "gp3" }
}

resource "kubernetes_manifest" "ebs_snapshot_class" {
  manifest = {
    "apiVersion" = "snapshot.storage.k8s.io/v1"
    "kind" = "VolumeSnapshotClass"
    "metadata" = { "name" = "ebs-snapshot-class" }
    "driver" = "ebs.csi.aws.com"
    "deletionPolicy" = "Delete"
  }
}
