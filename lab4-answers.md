# Lab 4 – Kubernetes Deployment and Services

## Purpose of Kubernetes Manifest Fields

| Field | Purpose |
|-------|---------|
| apiVersion | Specifies the Kubernetes API version used by the resource. |
| kind | Defines the resource type, such as Deployment or Service. |
| metadata | Contains identifying information such as name and labels. |
| spec | Defines the desired state of the resource. |
| replicas | Specifies the desired number of Pod instances. |
| selector | Identifies matching Pods through labels. |
| template | Defines the configuration of Pods created by a Deployment. |
| type | Specifies how a Service is exposed, such as ClusterIP or NodePort. |
| port | Specifies the port exposed by the Service. |
| targetPort | Specifies the destination port on the selected Pods. |

## Practical Observation

TaskFlow was deployed on a local Kind Kubernetes cluster.
The frontend maintained three replicas and was exposed using
a NodePort Service. Internal communication used ClusterIP Services.

When a frontend Pod was deleted, Kubernetes automatically
created a replacement Pod to maintain the desired replica count.
The verification framework confirmed recovery within 10 seconds.

All seven verification tests passed successfully.
