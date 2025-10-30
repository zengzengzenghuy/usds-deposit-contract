# Contract deployed bytecode verification

## Prerequisite

1. Setup and run

```shell
$ forge install && forge build
```

## Get deployed bytecode

**USDSDepositContract.sol**

1. Get deployed bytecode from local compilation:`out/USDSDepositContract.sol/USDSDepositContract.json`

2. Compare with the original deployed bytecode on-chain https://gnosisscan.io/address/0x5C183C8A49aBA6e31049997a56D75600E27FF8c9#code

The last 53 bytes is CBOR metadata. `0xa2646970667358221220a25f3cc9819d773b067507b0c756ee52c255dc0488b900614cdc5442dea631d164736f6c63430008190033`

Comparison of deployed contract (left) and local compilation(right)

1. With CBOR appended: https://www.diffchecker.com/Aj3JdObQ/
2. Without CBOR appended (Should match): https://www.diffchecker.com/8wsz2Whv/

https://repo.sourcify.dev/100/0x5C183C8A49aBA6e31049997a56D75600E27FF8c9

**TransparentUpgradeableProxy.sol (implementation BridgeRouter.sol)**

1. Get deployed bytecode from local compilation: `out/TransparentUpgradeableProxy.sol/TransparentUpgradeableProxy.json`.

2. Get deployed bytecode on-chain from https://etherscan.io/address/0x9a873656c19Efecbfb4f9FAb5B7acdeAb466a0B0#code

The last 53 bytes is CBOR metadata.
`0xa26469706673582212204afcbb0f51fe6cd26c03a4627c4956eb088f284b15bd4fa4f05ea3397aecef7c64736f6c63430008190033`

Due to the fact that `_admin`(ProxyAdmin contract) is an immutable variable in TransparentUpgradeableProxy.sol, the address is included in the deployed bytecode of TransparentUpgradeableProxy.sol.

In the deployed version, the `_admin` address in bytes32 is `0x000000000000000000000000d7e65a32bed4ce8cc57ec188f2bbb8016dc4b1cd`, offset 16 bytes in the deployed bytecode. The local compilation will give bytes32(0).

![](./static/TrasnparentUpgradeableProxy-sourcify.png)

Comparison of deployed contract (left) and local compilation(right)

1. With CBOR appended: https://www.diffchecker.com/jeeQ9PBf/
2. Without CBOR appended, with `_admin` variable as `000000000000000000000000d7e65a32bed4ce8cc57ec188f2bbb8016dc4b1cd` (Should match): https://www.diffchecker.com/YGnoxZXT/

https://repo.sourcify.dev/1/0x9a873656c19Efecbfb4f9FAb5B7acdeAb466a0B0

**ProxyAdmin.sol**

1. Get deployed bytecode from local compilation: `out/ProxyAdmin.sol/ProxyAdmin.json`.

2. Get deployed bytecode on-chain from https://etherscan.io/address/0xD7e65A32bEd4ce8cc57Ec188F2bBb8016dc4b1cd#code

The last 53 bytes is CBOR metadata.

`0xa2646970667358221220861f13245d91a36e531bdaac6b26431fc4fbebb02175008ffe403b0e841cdccc64736f6c63430008190033`

Comparison of deployed contract (left) and local compilation(right)

1. With CBOR appended: https://www.diffchecker.com/9LSKWWDX/
2. Without CBOR appended: https://www.diffchecker.com/uJ1ZsOOa/

-> https://playground.sourcify.dev/ and paste the address

## Audit

1. USDSDepositContract.sol is audited by Omega and Gnosis: https://github.com/gnosischain/tokenbridge-contracts/tree/feat/xdai-usds-migration/docs/audits

2. TransparentUpgradeableProxy.sol is deployed from [Openzeppelin/openzeppelin-contract@acd4ff7](https://github.com/OpenZeppelin/openzeppelin-contracts/tree/acd4ff74de833399287ed6b31b4debf6b2b35527) v5.2.0. Audited in [2024-10-v5.1.pdf](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/audits/2024-10-v5.1.pdf)

3. ProxyAdmibn.sol is deployed from [Openzeppelin/openzeppelin-contract@acd4ff7](https://github.com/OpenZeppelin/openzeppelin-contracts/tree/acd4ff74de833399287ed6b31b4debf6b2b35527) v5.2.0. Audited in [2023-10-v5.0.pdf](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/audits/2023-10-v5.0.pdf)
