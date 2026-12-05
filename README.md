# Block Scholes Oracle Interface

This repo defines the public interface for the Block Scholes Oracle smart
contracts. It should be used by clients to connect to our Oracle in order to
retrieve the latest feed data.

Refer to the [Integration Guide](https://block-scholes.gitbook.io/block-scholes)
to read a summary of the Oracle and integration guide. Reference documentation
for the interfaces and constants in this package may be found
[here](https://block-scholes.gitbook.io/block-scholes/interface).

## Check the bindings locally

```sh
npm ci
npm test
```

The Hardhat test deploys a fixture consumer and provider on the in-process
chain. It exercises the published option feed ID, nested parameters and
signed result through the actual interfaces.
