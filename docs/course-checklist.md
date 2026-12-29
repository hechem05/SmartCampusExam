# Course checklist

What the course handbooks ask of a good design. Used to review the project.

## Service design (chapters 1 and 3)

- [ ] Each service covers one business capability and has an owner
- [ ] Services are classified: entity, task, utility or adapter
- [ ] No shared database: each service owns its data
- [ ] Legacy or SOAP systems are hidden behind an adapter
- [ ] The integration style (ESB, gateway, broker, hybrid) is justified
- [ ] Failures are handled, with compensation (saga) where a process spans services

## Contracts (chapter 3)

- [ ] Contract written before the code (OpenAPI for REST, WSDL + XSD for SOAP)
- [ ] One error format for every service (Problem Details, RFC 9457)
- [ ] Idempotency key on operations that create something
- [ ] Version visible in the URL (`/v1/...`) and in event names

## Deployment (chapters 2 and 4)

- [ ] Versioned image tags, never `latest`
- [ ] Non-root containers with health checks and resource limits
- [ ] Configuration in environment variables, no secrets in Git
- [ ] Kubernetes: readiness and liveness probes, rolling update, rollback
- [ ] Gateway shows routing, 401, 404 and 429

## Communication, observability, security (chapters 5 to 7)

- [ ] Synchronous or asynchronous choice explained for each interaction
- [ ] Structured JSON logs with a correlation id; metrics and traces if required
- [ ] Tokens checked by the services too, not only by the gateway
- [ ] Inputs validated against the contract; XML external entities disabled
