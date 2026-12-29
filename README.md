# SOA Architecture and Web Services - TP

Practical project for the SOA Architecture and Web Services course.

**Status:** workspace ready, waiting for the TP instructions. No service has been built yet.

## Structure

| Folder | Purpose |
|---|---|
| `contracts/` | Service contracts, written before the code: OpenAPI (REST), WSDL/XSD (SOAP), events |
| `services/` | One folder per service, each with its own code, Dockerfile and data |
| `gateway/` | API gateway configuration: routing, authentication, rate limiting |
| `k8s/` | Kubernetes manifests |
| `docs/` | Requirements, course checklist, design decisions |
| `report/` | Final report and screenshots |

Folders the TP does not need will be removed once the instructions are known.

## Documents

- [Requirements](docs/requirements.md)
- [Course checklist](docs/course-checklist.md)
