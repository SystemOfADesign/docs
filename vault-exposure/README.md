# HashiCorp Security Assessment: Self-Hosted Vault (GCP) & GitHub Terraform

**Reference:** [HashiCorp Security Bulletin HCSEC-2026-64](https://hashicorp.com)  
**Environment:** Self-hosted HashiCorp Vault on GCP | Internal GitHub Org (Terraform + GitHub Secrets)

---

## 1. Incident Summary
* **December 5, 2026 (CI Supply-Chain Attack):** Two compromised HashiCorp GitHub bot accounts pushed branches to 12 repositories (including `hashicorp/vault`) attempting to exfiltrate CI secrets, signing credentials, and cloud tokens.
* **December 9, 2026 (HCP Terraform Intrusion):** Unauthorized access occurred within HashiCorp's hosted SaaS platform (HCP Terraform).
* **Forensic Findings:** HashiCorp confirmed that `Signore1` release-signing keys were not exfiltrated, no unauthorized releases were signed, and all published Vault binaries, official plugins, and the GCP Terraform provider are authentic and unmodified.

---

## 2. Risk Assessment for Our Environment

### What Is Not Directly Affected
* **Self-Hosted Vault on GCP:** Because our Vault instance runs inside our own GCP environment, it is isolated from HashiCorp's hosted cloud intrusion. Existing Vault binaries and plugins are verified safe.
* **Internal GitHub Terraform Runs:** Because we run Terraform in our own internal GitHub organization rather than HCP Terraform, our Terraform state files and GitHub Secrets were not inside HashiCorp's breached SaaS platform.

### Where Indirect & Operational Risks Remain
* **Unpinned CI/CD Dependencies:** GitHub Actions runners have access to our organization's GitHub Secrets to authenticate to GCP and Vault. Pulling unpinned HashiCorp Terraform providers, CLI binaries, or GitHub Actions during workflow runs risks ingesting compromised code if downstream credentials are abused before rotation completes.
* **Static Secrets in GitHub:** Storing long-lived GCP service account keys or Vault tokens in GitHub Secrets increases blast radius if a CI runner or third-party GitHub Action is ever compromised.

---

## 3. Immediate Mitigation Steps

1. **Freeze Automated Vault Upgrades on GCP**
   * Pause any automated scripts, container image auto-pulls, or package manager jobs that upgrade Vault binaries or plugins until HashiCorp confirms full credential rotation.
   * Verify SHA-256 checksums against official HashiCorp release manifests before performing any manual updates.

2. **Enforce Terraform Lockfiles in GitHub**
   * Ensure `.terraform.lock.hcl` is committed to the repository.
   * Update CI workflows to run `terraform init -lockfile=readonly` so pipelines fail rather than download unverified provider updates (especially `hashicorp/google` and `hashicorp/vault`).

3. **Pin HashiCorp GitHub Actions to Commit SHAs**
   * Replace mutable version tags (e.g., `@v3`) on actions like `hashicorp/setup-terraform` and `hashicorp/vault-action` with exact pre-December 5 full commit SHAs.

4. **Pause Automated Dependency Bumps**
   * Temporarily pause Dependabot or Renovate pull requests for Terraform CLI, HashiCorp providers, and HashiCorp GitHub Actions until `HCSEC-2026-64` is closed.

5. **Audit Logs & State Storage**
   * Check GCP and GitHub Actions logs since December 5 for any unexpected provider or binary downloads.
   * Confirm Terraform state is stored in an encrypted Google Cloud Storage (GCS) bucket with strict IAM permissions rather than in Git.

---

## 4. Next-Step Hardening (Reduce GitHub Secret Sprawl)

* **Migrate to GitHub OIDC + Vault:** Configure GitHub Actions OIDC (`id-token: write`) to authenticate directly with our GCP Vault's JWT auth method for short-lived, dynamic credentials instead of storing static Vault tokens or GCP keys in GitHub Secrets.
* **Fetch Secrets Dynamically in Terraform:** Use `vault_kv_secret_v2` or `vault_generic_secret` data sources so Terraform reads secrets at runtime rather than duplicating them in GitHub organization or repository secrets.
