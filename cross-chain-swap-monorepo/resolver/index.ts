import express from 'express';
import { SuiService } from './services/suiService';
import { EvmService } from './services/evmService';
import config from './config';

const app = express();
const port = config.port || 3000;

const suiService = new SuiService();
const evmService = new EvmService();

app.use(express.json());

// Endpoint to monitor Sui escrows
app.get('/api/sui/escrows', async (req, res) => {
    try {
        const escrows = await suiService.getEscrows();
        res.json(escrows);
    } catch (error) {
        res.status(500).json({ error: 'Failed to fetch Sui escrows' });
    }
});

// Endpoint to monitor Ethereum orders
app.get('/api/evm/orders', async (req, res) => {
    try {
        const orders = await evmService.getOrders();
        res.json(orders);
    } catch (error) {
        res.status(500).json({ error: 'Failed to fetch Ethereum orders' });
    }
});

// Start the server
app.listen(port, () => {
    console.log(`Resolver service running at http://localhost:${port}`);
});