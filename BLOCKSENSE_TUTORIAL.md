# 🔮 Blocksense Price Feed Tutorial
## Build Your Own Crypto Price Display (Super Simple Guide!)

### What You'll Build
A webpage that shows live cryptocurrency prices - like a digital stock ticker for crypto!

---

## 📋 Before You Start

You'll need:
1. **A computer** with internet
2. **MetaMask wallet** installed ([Get it here](https://metamask.io))
3. **Some test tokens** on Aurora Testnet (we'll show you how to get them FREE)
4. **A text editor** (like Notepad++ or VS Code)

---

## 🎯 Part 1: Get Your Test Tokens (FREE!)

### Step 1: Add Aurora Testnet to MetaMask

1. **Open MetaMask** (the fox icon in your browser)
2. **Click** the network dropdown at the top (probably says "Ethereum Mainnet")
3. **Click** "Add Network" 
4. **Click** "Add a network manually"
5. **Copy and paste** these EXACTLY:
   - **Network Name:** `Aurora Testnet`
   - **RPC URL:** `https://testnet.aurora.dev`
   - **Chain ID:** `1313161555`
   - **Symbol:** `ETH`
   - **Explorer:** `https://explorer.testnet.aurora.dev`
6. **Click** "Save"

✅ **Check:** MetaMask should now show "Aurora Testnet" at the top

### Step 2: Get FREE Test Tokens

⚠️ **Note:** Faucets sometimes run out of funds. If one doesn't work, try another!

**Option A: Aurora Faucet**
1. **Copy your wallet address** (click your account name in MetaMask)
2. **Go to:** https://aurora.dev/faucet
3. **Paste** your wallet address
4. **Click** "Send ETH"
5. **Wait** 30 seconds

**Option B: Discord Faucet (Most Reliable)**
1. Join Aurora Discord: https://discord.gg/auroralabs
2. Go to #testnet-faucet channel
3. Post your wallet address
4. Bot will send you test ETH

**Option C: Ask Your Instructor**
- Instructors usually have test ETH ready to distribute
- Just share your wallet address with them

📘 *Having issues? See `FAUCET_ALTERNATIVES.md` for more options!*

✅ **Check:** You should see ETH in your MetaMask on Aurora Testnet!

---

## 🏗️ Part 2: Create Your Project Folder

### Step 1: Make a New Folder

**On Windows:**
1. **Right-click** on your Desktop
2. **Select** "New" → "Folder"
3. **Name it:** `my-price-feed`

**On Mac:**
1. **Right-click** on your Desktop
2. **Select** "New Folder"
3. **Name it:** `my-price-feed`

**On Linux/WSL:**
```bash
mkdir ~/my-price-feed
cd ~/my-price-feed
```
📘 *Using Linux or WSL? See `LINUX_WSL_GUIDE.md` for specific instructions!*

### Step 2: Open the Folder
**Double-click** the folder to open it (or use `cd ~/my-price-feed` in terminal)

---

## 📝 Part 3: Create Your Smart Contract

### Step 1: Create the Contract File

1. **Open** your text editor (Notepad++ or VS Code)
2. **Create a new file**
3. **Copy and paste** this ENTIRE code:

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimplePriceFeed {
    // Store prices (in cents to avoid decimals)
    mapping(string => uint256) public prices;
    address public owner;
    
    constructor() {
        owner = msg.sender;
        // Set initial prices (in cents) - Current as of September 2024
        prices["BTC"] = 10900000;  // $109,000.00
        prices["ETH"] = 440000;    // $4,400.00
        prices["NEAR"] = 240;      // $2.40
        prices["AURORA"] = 8;      // $0.08
    }
    
    // Get price of a token
    function getPrice(string memory token) public view returns (uint256) {
        return prices[token];
    }
    
    // Update price (only owner can do this)
    function updatePrice(string memory token, uint256 newPrice) public {
        require(msg.sender == owner, "Only owner!");
        prices[token] = newPrice;
    }
}
```

4. **Save the file** as `SimplePriceFeed.sol` in your `my-price-feed` folder

✅ **Check:** You should have a file called `SimplePriceFeed.sol` in your folder

---

## 🚀 Part 4: Deploy Your Contract (The Easy Way!)

### Step 1: Open Remix (Online Tool)

1. **Go to:** https://remix.ethereum.org
2. **Wait** for it to load completely

### Step 2: Upload Your Contract

1. **Click** the "File Explorer" icon (📁) on the left
2. **Click** the "Upload File" button (⬆️)
3. **Select** your `SimplePriceFeed.sol` file
4. **Click** "Open"

### Step 3: Compile the Contract

1. **Click** the "Solidity Compiler" icon (🔧) on the left
2. **Click** the big blue "Compile SimplePriceFeed.sol" button
3. **Wait** for green checkmark ✅

### Step 4: Deploy to Aurora Testnet

1. **Click** the "Deploy & Run" icon (🚀) on the left
2. **In "Environment" dropdown**, select "Injected Provider - MetaMask"
3. **MetaMask will pop up** - click "Connect"
4. **Make sure** MetaMask shows "Aurora Testnet"
5. **Click** the orange "Deploy" button
6. **MetaMask will pop up** - click "Confirm"
7. **Wait** 30 seconds

### Step 5: Save Your Contract Address

1. **Look** in the "Deployed Contracts" section (bottom left)
2. **Click** the copy button next to your contract
3. **Paste** it somewhere safe (like a new text file)

✅ **Check:** You should have a contract address that looks like: `0x1234...5678`

---

## 🎨 Part 5: Create Your Price Display Website

### Step 1: Create the HTML File

1. **Open** your text editor
2. **Create a new file**
3. **Copy and paste** this ENTIRE code:

```html
<!DOCTYPE html>
<html>
<head>
    <title>My Crypto Prices</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-align: center;
            padding: 50px;
        }
        
        h1 {
            font-size: 48px;
            margin-bottom: 30px;
        }
        
        .price-box {
            background: rgba(255,255,255,0.2);
            border-radius: 20px;
            padding: 30px;
            margin: 20px auto;
            max-width: 400px;
        }
        
        .token-name {
            font-size: 24px;
            font-weight: bold;
        }
        
        .token-price {
            font-size: 36px;
            margin: 10px 0;
        }
        
        button {
            background: white;
            color: #667eea;
            border: none;
            padding: 15px 30px;
            font-size: 18px;
            border-radius: 30px;
            cursor: pointer;
            margin: 10px;
        }
        
        button:hover {
            transform: scale(1.05);
        }
        
        #status {
            margin: 20px 0;
            font-size: 18px;
        }
        
        .loading {
            color: yellow;
        }
        
        .success {
            color: #4CAF50;
        }
        
        .error {
            color: #ff6b6b;
        }
    </style>
</head>
<body>
    <h1>🚀 My Crypto Price Feed</h1>
    
    <div id="status">Click "Connect Wallet" to start!</div>
    
    <button onclick="connectWallet()">Connect Wallet</button>
    <button onclick="loadPrices()" style="display:none" id="refreshBtn">Refresh Prices</button>
    
    <div id="pricesContainer"></div>
    
    <script src="https://cdn.ethers.io/lib/ethers-5.7.2.umd.min.js"></script>
    <script>
        // IMPORTANT: Replace this with YOUR contract address!
        const CONTRACT_ADDRESS = "0x_YOUR_CONTRACT_ADDRESS_HERE";
        
        // Contract ABI (tells the website how to talk to your contract)
        const ABI = [
            "function getPrice(string token) view returns (uint256)",
            "function updatePrice(string token, uint256 newPrice)",
            "function owner() view returns (address)"
        ];
        
        let provider;
        let signer;
        let contract;
        
        async function connectWallet() {
            try {
                // Check if MetaMask is installed
                if (typeof window.ethereum === 'undefined') {
                    alert('Please install MetaMask first!');
                    return;
                }
                
                // Show loading message
                document.getElementById('status').innerHTML = '<span class="loading">Connecting...</span>';
                
                // Connect to MetaMask
                await window.ethereum.request({ method: 'eth_requestAccounts' });
                
                // Set up connection
                provider = new ethers.providers.Web3Provider(window.ethereum);
                signer = provider.getSigner();
                
                // Connect to your contract
                contract = new ethers.Contract(CONTRACT_ADDRESS, ABI, signer);
                
                // Update display
                document.getElementById('status').innerHTML = '<span class="success">✅ Connected!</span>';
                document.getElementById('refreshBtn').style.display = 'inline-block';
                
                // Load prices
                await loadPrices();
                
            } catch (error) {
                document.getElementById('status').innerHTML = '<span class="error">❌ Error: ' + error.message + '</span>';
            }
        }
        
        async function loadPrices() {
            try {
                // Show loading message
                document.getElementById('status').innerHTML = '<span class="loading">Loading prices...</span>';
                
                // List of tokens to check
                const tokens = ['BTC', 'ETH', 'NEAR', 'AURORA'];
                
                // Container for prices
                let html = '';
                
                // Get each price
                for (let token of tokens) {
                    const priceInCents = await contract.getPrice(token);
                    const priceInDollars = priceInCents / 100;
                    
                    html += `
                        <div class="price-box">
                            <div class="token-name">${token}</div>
                            <div class="token-price">$${priceInDollars.toFixed(2)}</div>
                        </div>
                    `;
                }
                
                // Show prices
                document.getElementById('pricesContainer').innerHTML = html;
                document.getElementById('status').innerHTML = '<span class="success">✅ Prices loaded!</span>';
                
            } catch (error) {
                document.getElementById('status').innerHTML = '<span class="error">❌ Error loading prices</span>';
            }
        }
    </script>
</body>
</html>
```

4. **IMPORTANT:** Find the line that says `const CONTRACT_ADDRESS = "0x_YOUR_CONTRACT_ADDRESS_HERE"`
5. **Replace** `0x_YOUR_CONTRACT_ADDRESS_HERE` with YOUR contract address from Part 4
6. **Save the file** as `index.html` in your `my-price-feed` folder

---

## 🎉 Part 6: Test Your Price Feed!

### Step 1: Open Your Website

1. **Go to** your `my-price-feed` folder
2. **Double-click** the `index.html` file
3. Your website should open in your browser!

### Step 2: Connect and View Prices

1. **Click** "Connect Wallet"
2. **MetaMask will pop up** - click "Connect"
3. **Wait** a few seconds
4. You should see the prices appear!

---

## 🎯 Troubleshooting Guide

### Problem: "Please install MetaMask first!"
**Solution:** Install MetaMask from https://metamask.io

### Problem: Prices don't show up
**Solution:** 
1. Make sure you're on Aurora Testnet in MetaMask
2. Check that you replaced the CONTRACT_ADDRESS correctly
3. Try refreshing the page

### Problem: "Error: Network Error"
**Solution:** Switch to Aurora Testnet in MetaMask

### Problem: Contract won't deploy
**Solution:** Make sure you have test ETH from the faucet

---

## 🌟 Congratulations!

You've just built your first blockchain price feed! You:
- ✅ Deployed a smart contract
- ✅ Created a website
- ✅ Connected them together
- ✅ Displayed live data from the blockchain!

---

## 📚 What's Next?

### Make It Better:
1. **Add more tokens** - Edit the contract to include more cryptocurrencies
2. **Style it up** - Change colors and fonts in the HTML
3. **Add features** - Show price changes, add charts, etc.

### Deploy to Your Virtual Chain:
When your virtual chain is ready, you can deploy this same code there! Just:
1. Add your virtual chain to MetaMask (like you did with Aurora Testnet)
2. Deploy the contract to your chain
3. Update the CONTRACT_ADDRESS
4. Done!

---

## 🆘 Need Help?

- **Aurora Discord:** https://discord.gg/auroralabs
- **Aurora Docs:** https://doc.aurora.dev
- **Remix Help:** https://remix-ide.readthedocs.io

---

*Built with ❤️ for Aurora Bootcamp Week 3*