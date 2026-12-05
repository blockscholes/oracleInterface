const assert = require("node:assert/strict");
const { artifacts, network } = require("hardhat");

describe("published oracle bindings", function () {
  it("round-trips a nested option feed request and a signed value through the interface", async function () {
    const { bytecode } = await artifacts.readArtifact("OracleBindingSmoke");
    const [sender] = await network.provider.send("eth_accounts");
    const transaction = await network.provider.send("eth_sendTransaction", [
      { from: sender, data: bytecode },
    ]);
    const receipt = await network.provider.send("eth_getTransactionReceipt", [
      transaction,
    ]);
    assert.equal(receipt.status, "0x1");
    assert.ok(receipt.contractAddress);
  });
});
