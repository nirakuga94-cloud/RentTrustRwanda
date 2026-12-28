# RentTrust Rwanda

RentTrust Rwanda is an Ethereum Sepolia decentralised application (DApp) for recording rental agreements and rent-payment acknowledgements between landlords and tenants (ukodesha).

## Problem
In the Kigali rental community, informal rental and payment records can lead to disagreements. This prototype provides shared, inspectable agreement and acknowledgement records. It does not verify or transfer actual money.

## Technologies
- Solidity ^0.8.34 (compiled using solc 0.8.34 in Remix IDE)
- Ethereum Sepolia testnet
- MetaMask and WalletConnect for Remix deployment
- HTML, CSS and JavaScript in `index.html`
- ethers.js 6.13.5 (loaded from a CDN)
- Visual Studio Code with Live Server on Windows 11

## Files
- `RentTrustRwanda.sol`: smart contract source
- `index.html`: standalone frontend with embedded CSS and JavaScript

## Main features
- `createAgreement(address _ukodesha, uint256 _monthlyRent)`
- `recordPayment(uint256 _agreementId, uint256 _amount)`
- `confirmPayment(uint256 _paymentId)`
- `getAgreement(uint256 _agreementId)` and `getPayment(uint256 _paymentId)`
- `agreementCount()` and `paymentCount()`

The landlord records payment acknowledgements; the registered ukodesha confirms them. Both can inspect public records.

## Run locally
1. Open this repository folder in Visual Studio Code.
2. Open `index.html` with the Live Server extension. Internet access is required for the ethers.js CDN.
3. Install or enable MetaMask in the browser and select Ethereum Sepolia.
4. Paste the deployed contract address into the frontend:
   `0xdc28575d4210edc4f6f6759d7fa9f09c998fc879`
5. Click **Connect MetaMask**.
6. As landlord, create an agreement with a different ukodesha wallet address, then record a payment acknowledgement.
7. Switch MetaMask to the registered ukodesha wallet (with Sepolia test ETH for gas) to confirm the payment.
8. Use the view buttons to read agreement and payment records.

## Deployment evidence
- Network: Ethereum Sepolia (chain ID 11155111)
- Contract: `0xdc28575d4210edc4f6f6759d7fa9f09c998fc879`
- Deployment transaction: `0x2bd1084362db6ba27fb2f1853f15a289982190ddf8bba706efdcea6fc3c508c5`
- Block: 12426168

## Limitations and safety
This is a testnet prototype, not a payment gateway. No RWF or Mobile Money is transferred. It has no formal security audit, identity verification, agreement cancellation or dispute resolution. Never share private keys, recovery phrases or API credentials.

## Assistance acknowledgement
Microsoft Copilot assisted with development explanations, troubleshooting, frontend/code guidance and report drafting. The implementation was exercised and documented through Remix, MetaMask and Sepolia tests.
