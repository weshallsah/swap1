import { useEffect, useState } from 'react';
import { ethers } from 'ethers';

const useEthereum = () => {
    const [provider, setProvider] = useState(null);
    const [signer, setSigner] = useState(null);
    const [account, setAccount] = useState(null);

    useEffect(() => {
        const initEthereum = async () => {
            if (window.ethereum) {
                const ethProvider = new ethers.providers.Web3Provider(window.ethereum);
                setProvider(ethProvider);
                const ethSigner = ethProvider.getSigner();
                setSigner(ethSigner);
                const accounts = await ethProvider.send("eth_requestAccounts", []);
                setAccount(accounts[0]);
            } else {
                console.error("Please install MetaMask!");
            }
        };

        initEthereum();
    }, []);

    const sendTransaction = async (transaction) => {
        if (!signer) throw new Error("Signer is not initialized");
        return await signer.sendTransaction(transaction);
    };

    return { provider, signer, account, sendTransaction };
};

export default useEthereum;