# gateway-api

[Gateway API](https://gateway-api.sigs.k8s.io/) **v1.7.1**, standard channel only, generated from
`https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.7.1/standard-install.yaml`.

```ts
import { gateway, httpRoute, grpcRoute } from "github.com/cloudticon/crds/gateway-api@v1.7.1+k8s.1";
```

| Module | Kinds |
| --- | --- |
| `gateway-networking-k8s-io/v1` (re-exported by `index.ts`) | `backendTLSPolicy`, `gateway`, `gatewayClass`, `grpcRoute`, `httpRoute`, `listenerSet`, `referenceGrant`, `tcpRoute`, `tlsRoute`, `udpRoute` |
| `gateway-networking-k8s-io/v1beta1` | `gateway`, `gatewayClass`, `httpRoute`, `referenceGrant` |

Every v1beta1 kind is also served as v1, so `index.ts` re-exports v1 only. For v1beta1 import
`github.com/cloudticon/crds/gateway-api@v1.7.1+k8s.1/gateway-networking-k8s-io/v1beta1`.

The experimental channel is not included. Regenerate with `scripts/regen.sh gateway-api`.
