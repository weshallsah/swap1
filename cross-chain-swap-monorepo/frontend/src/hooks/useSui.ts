import { useEffect, useState } from 'react';
import { connectToSui, getAccount, executeTransaction } from '../utils/suiUtils';

const useSui = () => {
    const [account, setAccount] = useState(null);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    useEffect(() => {
        const initializeSui = async () => {
            try {
                await connectToSui();
                const accountData = await getAccount();
                setAccount(accountData);
            } catch (err) {
                setError(err.message);
            } finally {
                setLoading(false);
            }
        };

        initializeSui();
    }, []);

    const sendTransaction = async (transactionData) => {
        setLoading(true);
        try {
            const result = await executeTransaction(transactionData);
            return result;
        } catch (err) {
            setError(err.message);
        } finally {
            setLoading(false);
        }
    };

    return { account, loading, error, sendTransaction };
};

export default useSui;