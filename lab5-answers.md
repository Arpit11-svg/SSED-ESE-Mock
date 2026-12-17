# Lab 5 – Application Release Management with Helm

## Question
Explain how Helm manages application releases across install,
upgrade, rollback and uninstall operations, and describe what
happens to revision numbering during a rollback.

## Answer

Helm is a Kubernetes package manager that simplifies application
deployment and release management using reusable Helm charts.

1. Install – Deploys an application using a Helm chart and
   creates the initial release as Revision 1.

2. Upgrade – Updates an existing release using modified
   configuration or container images and creates a new revision.

3. Rollback – Restores the configuration of a previous revision
   while creating a new revision to preserve release history.

4. Uninstall – Removes the Helm release and its managed
   Kubernetes resources.

## Practical Observation

| Revision | Operation | Image Version |
|----------|-----------|---------------|
| 1 | Install | 1.0.0 |
| 2 | Upgrade | 2.0.0 |
| 3 | Rollback | 1.0.0 |

The rollback restored Version 1.0.0 as Revision 3.
Revision numbers increase monotonically to maintain an
audit trail of release operations.

All six verification tests passed with a score of 18/18.
